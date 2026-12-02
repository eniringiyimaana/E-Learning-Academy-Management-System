-- Introduction to HTML course
-- Instructor: Niringiyimaana Emmanuel (matched by email)
-- Content: original lesson notes summarised from the W3Schools HTML Tutorial
-- https://www.w3schools.com/html/ with direct reference links in learning materials.
-- Safe to run on a fresh install (after seed.sql) or on an existing installation.
SET NAMES utf8mb4;

INSERT INTO users (role_id, first_name, last_name, email, phone, password_hash, status, email_verified_at, created_at, updated_at)
SELECT (SELECT id FROM roles WHERE slug = 'instructor'), 'Niringiyimaana', 'Emmanuel', 'emmanuelniringiyimaana@gmail.com', NULL,
       '$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu', 'active', NOW(), NOW(), NOW()
FROM (SELECT 1) AS seed
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com');


INSERT INTO instructor_profiles (user_id, employee_id, specialization, qualifications, years_experience, created_at, updated_at)
SELECT u.id, 'YCBN-ICT-005', 'ICT', 'Web development and digital skills instructor', 0, NOW(), NOW()
FROM users u WHERE u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM instructor_profiles ip WHERE ip.user_id = u.id OR ip.employee_id = 'YCBN-ICT-005');


-- Reuse the existing account if present; the SELECT above only creates it when missing.

UPDATE instructor_profiles SET specialization = 'ICT' WHERE user_id = (SELECT id FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com') AND (specialization IS NULL OR specialization = '');


INSERT INTO courses (category_id, instructor_id, code, title, slug, subtitle, description, objectives, requirements, duration_hours, price, level, language, max_students, completion_rule, status, featured)
SELECT (SELECT id FROM course_categories WHERE slug = 'ai-digital-skills'), (SELECT id FROM users WHERE email = 'emmanuelniringiyimaana@gmail.com'), 'YCBN-HTML1', 'Introduction to HTML', 'introduction-to-html', 'Beginner-friendly web fundamentals · self-paced', 'Learn the building blocks of the web with lessons adapted from the W3Schools HTML Tutorial. Start with the document skeleton, then practise elements, links, images, lists, tables, forms and semantic structure. Every lesson includes original short notes, example code and a link to the matching W3Schools reference and Try it exercise. Content is summarised for teaching purposes; full tutorials and exercises remain on W3Schools.', 'Explain what HTML does and how a browser uses it; Write a valid HTML5 document skeleton; Use elements, tags and attributes correctly; Create headings, paragraphs, links, images, lists and tables; Build a simple form and recognise common input types; Structure a page with semantic elements; Apply the skills in a small practice web page', 'No programming experience needed. A phone, tablet or computer with an internet connection and a browser. Use a simple text editor on your device or the free W3Schools Try it editor.', 8, 50000.00, 'beginner', 'English', 500, 80, 'published', 0
WHERE NOT EXISTS (SELECT 1 FROM courses WHERE code = 'YCBN-HTML1' OR slug = 'introduction-to-html');


INSERT INTO course_instructors (course_id, instructor_id, is_lead)
SELECT c.id, u.id, 1 FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM course_instructors ci WHERE ci.course_id = c.id AND ci.instructor_id = u.id);


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Getting Started with HTML', 'How HTML works, your first page, elements, attributes and document metadata.', 1, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Getting Started with HTML');


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Building Page Content', 'Headings, links, images, lists and tables - the content building blocks of a page.', 2, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Building Page Content');


INSERT INTO course_modules (course_id, title, description, sort_order, created_at, updated_at)
SELECT c.id, 'Forms, Semantics and Practice', 'Forms, semantic structure, a short practice project and the course knowledge check.', 3, NOW(), NOW()
FROM courses c WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM course_modules m WHERE m.course_id = c.id AND m.title = 'Forms, Semantics and Practice');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'What is HTML?', 'intro-html-what-is-html', 'Understand what HTML is, what a browser does with it, and what a web page is made of.', 'HTML stands for Hyper Text Markup Language. It is not a programming language: it is a markup language that describes the structure of a web page.

A browser reads an HTML file and turns the marked-up text into the page you see. The tags are not displayed; they tell the browser what each piece of content means.

Key ideas from the W3Schools introduction:
- HTML describes the structure of a web page.
- A page is made of elements; elements tell the browser how to display content.
- Elements label pieces of content, for example: this is a heading, this is a paragraph, this is a link.

Example of a very small page:
<!DOCTYPE html>
<html>
<head>
  <title>My first page</title>
</head>
<body>
  <h1>Hello, world</h1>
  <p>This is my first paragraph.</p>
</body>
</html>

Before you continue: open the W3Schools Try it editor linked in the materials and change the heading text. Notice how the browser updates when you edit the HTML.

Source for this topic: W3Schools HTML Introduction (https://www.w3schools.com/html/html_intro.asp).', 30, 1, 1, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-what-is-html' OR (l.course_id = c.id AND l.title = 'What is HTML?'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Introduction', 'link', 'https://www.w3schools.com/html/html_intro.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-what-is-html'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Introduction');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: a simple HTML document', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_default', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-what-is-html'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: a simple HTML document');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Your First HTML Page', 'intro-html-first-page', 'Create a valid HTML5 document with a doctype, head, title and body.', 'Every page starts with a document skeleton. The pieces you will use most often are:

<!DOCTYPE html>  tells the browser this is an HTML5 document.
<html>           the root element that wraps the whole page.
<head>           information about the page, not shown as page content.
<title>          the name in the browser tab and in search results.
<body>           the visible area: headings, text, images, links and more.

Build this file in a text editor and save it as index.html:
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Introduction to HTML</title>
</head>
<body>
  <h1>My first HTML page</h1>
  <p>I am learning HTML with the W3Schools tutorial.</p>
</body>
</html>

Open the file in a browser. Then change the title and the paragraph and refresh. This simple loop - edit, save, refresh - is how you will learn the rest of the course.

Good habits from the start: use lowercase tag names, indent nested tags, and close every element that needs a closing tag.

Source for this topic: W3Schools HTML Basic (https://www.w3schools.com/html/html_basic.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-first-page' OR (l.course_id = c.id AND l.title = 'Your First HTML Page'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Basic', 'link', 'https://www.w3schools.com/html/html_basic.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-first-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Basic');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: basic HTML structure', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_basic', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-first-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: basic HTML structure');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Elements, Tags and Nesting', 'intro-html-elements-tags', 'Recognise start tags, end tags, empty elements and nested elements.', 'An HTML element is everything from its start tag to its end tag:

<h1>A heading</h1>
Start tag: <h1>   Content: A heading   End tag: </h1>

A paragraph works the same way: <p>A paragraph.</p>

Empty elements have no content and no end tag. The line break <br> is one example; the image <img> is another.

Elements can be nested: they can contain other elements. A typical page has <html> on the outside, <body> inside it, and headings and paragraphs inside <body>. Keep the nesting tidy - close the innermost element first.

The W3Schools guide recommends lowercase tags. HTML is forgiving, but lowercase and properly closed tags make your code predictable and easier to maintain.

Quick practice:
1. Write a <p> element with a sentence inside it.
2. Put a <br> in the middle of the sentence.
3. Wrap the sentence in a <div> element and check that the page still looks right.

Source for this topic: W3Schools HTML Elements (https://www.w3schools.com/html/html_elements.asp).', 35, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-elements-tags' OR (l.course_id = c.id AND l.title = 'Elements, Tags and Nesting'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Elements', 'link', 'https://www.w3schools.com/html/html_elements.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-elements-tags'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Elements');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools tag reference', 'link', 'https://www.w3schools.com/tags/default.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-elements-tags'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools tag reference');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Attributes and Page Metadata', 'intro-html-attributes-metadata', 'Use attributes to add information to elements, and understand what belongs in head.', 'Attributes give extra information about an element. They are written inside the start tag as name and value pairs:

<a href="https://www.w3schools.com">W3Schools</a>
<img src="logo.png" alt="Academy logo">

Common attributes you will meet early:
- href: the destination of a link
- src: the source file of an image or media element
- alt: alternative text for an image
- title: extra information, often shown as a tooltip
- class and id: hooks for CSS styling and JavaScript
- lang: the language of the document or part of it

The <head> element holds metadata: information about the page that is not displayed on the page itself. Useful head elements are <title>, <meta charset="UTF-8"> and <meta name="viewport" content="width=device-width, initial-scale=1.0">. The viewport tag helps your page work on phones.

Rule of thumb: content goes in <body>; information about the page goes in <head>.

Source for this topic: W3Schools HTML Attributes (https://www.w3schools.com/html/html_attributes.asp) and W3Schools HTML Head (https://www.w3schools.com/html/html_head.asp).', 40, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Getting Started with HTML'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata' OR (l.course_id = c.id AND l.title = 'Attributes and Page Metadata'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Attributes', 'link', 'https://www.w3schools.com/html/html_attributes.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Attributes');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Head', 'link', 'https://www.w3schools.com/html/html_head.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-attributes-metadata'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Head');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Headings and Paragraphs', 'intro-html-headings-paragraphs', 'Use the heading hierarchy and paragraphs to give text structure and meaning.', 'Headings are titles and subtitles. HTML gives you six levels: <h1> to <h6>. <h1> is the most important and <h6> the least.

Use them in order: one main <h1> for the page, then <h2> for major sections, then <h3> for smaller sections. Do not pick a heading because of its size - pick it because of its meaning. You can change the size later with CSS.

Paragraphs use the <p> element. Browsers add space around paragraphs automatically, so you do not need to press Enter repeatedly.

<h1>Introduction to HTML</h1>
<p>HTML describes the structure of a web page.</p>
<h2>Why learn HTML?</h2>
<p>Every web page is built from it.</p>

Two useful small elements:
- <br> inserts a single line break.
- <hr> draws a thematic break, such as a separator between sections.

Source for this topic: W3Schools HTML Headings (https://www.w3schools.com/html/html_headings.asp) and W3Schools HTML Paragraphs (https://www.w3schools.com/html/html_paragraphs.asp).', 30, 1, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs' OR (l.course_id = c.id AND l.title = 'Headings and Paragraphs'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Headings', 'link', 'https://www.w3schools.com/html/html_headings.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Headings');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Paragraphs', 'link', 'https://www.w3schools.com/html/html_paragraphs.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-headings-paragraphs'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Paragraphs');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Links and Navigation', 'intro-html-links', 'Connect pages with the anchor element, and choose the right path and target.', 'The <a> element creates a hyperlink. Its href attribute holds the destination, and the text between the tags is the link text people see.

<a href="https://www.w3schools.com/html/">HTML tutorial</a>

Two kinds of path:
- Absolute URL: a full address such as https://www.w3schools.com/html/. Use it for other websites.
- Relative URL: a path such as about.html or pages/contact.html. Use it for pages inside your own site.

The target attribute controls where the page opens. The default _self reuses the current tab; _blank opens a new tab. If you use _blank, add rel="noopener" for safer behaviour.

A link does not have to be text - an <img> inside an <a> becomes a clickable image. The mailto: scheme opens the visitor''s email app: <a href="mailto:info@ycbn.org">Email us</a>.

Write link text that describes the destination. "Read the HTML guide" is more useful than "click here".

Source for this topic: W3Schools HTML Links (https://www.w3schools.com/html/html_links.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-links' OR (l.course_id = c.id AND l.title = 'Links and Navigation'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Links', 'link', 'https://www.w3schools.com/html/html_links.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-links'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Links');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: link to another page', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_links_w3schools', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-links'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: link to another page');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Images and Alt Text', 'intro-html-images', 'Add images with src and alt, and use sensible sizes and formats.', 'The <img> element displays an image. It is an empty element: no closing tag.

<img src="images/logo.png" alt="Academy logo" width="200">

The src attribute tells the browser where to find the image. Use a relative path for images in your own project and a full URL for images hosted elsewhere.

The alt attribute describes the image. It is shown when the image cannot load, and screen readers use it to describe the picture to people who cannot see it. Write what the image means in this context, not just "image".

For size, W3Schools recommends CSS because it works better with styling:
<img src="logo.png" alt="Academy logo" style="width:200px;">
The width and height attributes also work and help the browser reserve space while the image loads.

Common formats: JPEG for photos, PNG for images that need transparency, SVG for sharp scalable graphics, GIF for simple animation. Large image files slow down a page, so keep them as small as you reasonably can and respect copyright when using images from the web.

Source for this topic: W3Schools HTML Images (https://www.w3schools.com/html/html_images.asp).', 35, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-images' OR (l.course_id = c.id AND l.title = 'Images and Alt Text'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Images', 'link', 'https://www.w3schools.com/html/html_images.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-images'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Images');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'Try it: add an image', 'link', 'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_images', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-images'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'Try it: add an image');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Lists and Tables', 'intro-html-lists-tables', 'Organise related items with lists and tabular data with tables.', 'Use a list when items belong together.

Unordered list (bullets): <ul> with <li> items.
Ordered list (numbers): <ol> with <li> items.
Description list (terms and definitions): <dl> with <dt> for the term and <dd> for its description.

<ul>
  <li>HTML</li>
  <li>CSS</li>
  <li>JavaScript</li>
</ul>

Use a table when information naturally fits rows and columns, such as a timetable or a price comparison.

<table>
  <tr><th>Topic</th><th>Hours</th></tr>
  <tr><td>HTML basics</td><td>8</td></tr>
</table>

<table> is the container, <tr> is a row, <th> is a header cell and <td> is a normal data cell. <caption> can add a title to the table; <thead>, <tbody> and <tfoot> group its parts. Keep the number of cells consistent in each row.

Do not use tables for page layout - use CSS for that. Tables are for data.

Source for this topic: W3Schools HTML Lists (https://www.w3schools.com/html/html_lists.asp) and W3Schools HTML Tables (https://www.w3schools.com/html/html_tables.asp).', 45, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Building Page Content'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-lists-tables' OR (l.course_id = c.id AND l.title = 'Lists and Tables'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Lists', 'link', 'https://www.w3schools.com/html/html_lists.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-lists-tables'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Lists');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Tables', 'link', 'https://www.w3schools.com/html/html_tables.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-lists-tables'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Tables');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Forms for User Input', 'intro-html-forms', 'Collect information with form elements, labels and common input types.', 'A form collects user input. The <form> element wraps the controls, and its action attribute says where the data should be sent when the user submits.

<form action="/signup" method="post">
  <label for="name">Full name</label>
  <input id="name" name="fullname" type="text">
  <input type="submit" value="Send">
</form>

Important details:
- The name attribute is the key sent with the value to the server.
- The id attribute connects a <label> to its control through the label''s for attribute. This helps accessibility and makes the label clickable.
- Common input types from the W3Schools guide: text, radio, checkbox, submit and button. HTML also provides email, password, number, date and others.
- Radio buttons let the visitor choose one option from a group; checkboxes allow zero or more.

Always label your inputs. A field with no label is hard to use, especially for people using assistive technology.

Source for this topic: W3Schools HTML Forms (https://www.w3schools.com/html/html_forms.asp) and HTML Input Types (https://www.w3schools.com/html/html_form_input_types.asp).', 45, 1, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-forms' OR (l.course_id = c.id AND l.title = 'Forms for User Input'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Forms', 'link', 'https://www.w3schools.com/html/html_forms.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-forms'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Forms');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Input Types', 'link', 'https://www.w3schools.com/html/html_form_input_types.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-forms'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Input Types');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Semantic HTML', 'intro-html-semantic', 'Use meaningful section tags so people and machines can understand your page.', 'A semantic element describes its meaning, not just how it looks. Compare <div class="header"> with <header>: the second one tells browsers, screen readers and search engines what the content is.

Common semantic elements from the W3Schools guide:
- <header>: introductory content for a page or section
- <nav>: a block of navigation links
- <main>: the main content of the document
- <article>: independent, self-contained content
- <section>: a section within a document
- <aside>: content alongside the main content
- <footer>: closing content for a page or section
- <figure> with <figcaption>: an illustration and its caption
- <details> with <summary>: content the visitor can open and close

A simple page outline:
<body>
  <header>...</header>
  <nav>...</nav>
  <main>
    <article>...</article>
  </main>
  <aside>...</aside>
  <footer>...</footer>
</body>

Why it matters: assistive tools can navigate the page more easily, search engines understand the structure better, and your code is easier for your future self to maintain.

Source for this topic: W3Schools HTML Semantic Elements (https://www.w3schools.com/html/html5_semantic_elements.asp).', 40, 2, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-semantic' OR (l.course_id = c.id AND l.title = 'Semantic HTML'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Semantic Elements', 'link', 'https://www.w3schools.com/html/html5_semantic_elements.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-semantic'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Semantic Elements');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Summary', 'link', 'https://www.w3schools.com/html/html_summary.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-semantic'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Summary');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Build a Small Web Page', 'intro-html-practice-page', 'Put the course together in one complete practice page.', 'Now build a single page called index.html that uses what you have learned. Aim for a simple personal introduction or a short "about my skills" page.

Checklist:
1. Start with <!DOCTYPE html> and <html lang="en">.
2. In <head>, add charset, viewport and a meaningful <title>.
3. In <body>, use <header> and <nav> for the top of the page.
4. Add one <h1> and at least two <h2> sections with paragraphs.
5. Include one link to another website and one relative link to a second page you create.
6. Add an image with useful alt text.
7. Add either an unordered or ordered list.
8. Add a small table of two or three rows.
9. Add a short form with a label, a text input and a submit button.
10. Wrap the main area in <main> and finish with <footer>.

Save the file and open it in your browser. Check that every link works, every image loads, and every input has a label. Then ask a friend to read the page and tell you what it is about - that is a good test of structure.

Optional: continue with the W3Schools HTML project page linked in the materials.

Built from the topics in the W3Schools HTML Tutorial (https://www.w3schools.com/html/default.asp).', 50, 3, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-practice-page' OR (l.course_id = c.id AND l.title = 'Build a Small Web Page'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Projects', 'link', 'https://www.w3schools.com/html/html_projects.php', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-practice-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Projects');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Examples', 'link', 'https://www.w3schools.com/html/html_examples.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-practice-page'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Examples');


INSERT INTO lessons (course_id, module_id, title, slug, description, content, duration_minutes, sort_order, is_preview, status, created_at, updated_at)
SELECT c.id, m.id, 'Check Your Understanding', 'intro-html-check-understanding', 'Review the course, take the knowledge check and plan your next step.', 'You have covered the foundations of HTML. Review these before taking the course quiz:

- HTML describes the structure of a page; browsers render it, people read it.
- A document begins with <!DOCTYPE html>, then <html>, <head> and <body>.
- An element is start tag + content + end tag; empty elements such as <br> and <img> have no end tag.
- Attributes add details: href for links, src and alt for images, name and id for form controls.
- Headings run from <h1> (most important) to <h6> (least important).
- Lists group related items; tables show data in rows and columns.
- Forms collect input; labels make them usable.
- Semantic tags such as <header>, <nav>, <main> and <footer> describe the page structure.

Take the "Introduction to HTML - Knowledge Check" quiz from your course page. You need 3 out of 5 questions correct to pass.

Where to go next:
1. Practise the W3Schools HTML exercises and quiz linked in the materials.
2. Learn CSS to control how your page looks.
3. Then explore JavaScript to make pages interactive.

All lesson notes in this course are original summaries built from the W3Schools HTML Tutorial. The full tutorial, Try it editor and reference belong to W3Schools: https://www.w3schools.com/html/', 25, 4, 0, 'published', NOW(), NOW()
FROM courses c JOIN course_modules m ON m.course_id = c.id AND m.title = 'Forms, Semantics and Practice'
WHERE c.code = 'YCBN-HTML1'
AND NOT EXISTS (SELECT 1 FROM lessons l WHERE l.slug = 'intro-html-check-understanding' OR (l.course_id = c.id AND l.title = 'Check Your Understanding'));


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Quiz', 'link', 'https://www.w3schools.com/html/html_quiz.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Quiz');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Exercises', 'link', 'https://www.w3schools.com/html/html_exercises.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Exercises');


INSERT INTO learning_materials (lesson_id, course_id, title, type, external_url, downloadable, sort_order, created_at, updated_at)
SELECT l.id, l.course_id, 'W3Schools: HTML Tutorial home', 'link', 'https://www.w3schools.com/html/default.asp', 0, 1, NOW(), NOW()
FROM lessons l WHERE l.slug = 'intro-html-check-understanding'
AND NOT EXISTS (SELECT 1 FROM learning_materials lm WHERE lm.lesson_id = l.id AND lm.title = 'W3Schools: HTML Tutorial home');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Introduction to HTML - Knowledge Check', 'Five short questions on the foundations of HTML.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Introduction to HTML - Knowledge Check');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element is the root of an HTML document?', 1.00, 1, 'The <html> element wraps the whole page; <head> and <body> live inside it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<html>', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<body>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<body>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<document>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is the root of an HTML document?' AND qo.option_text = '<document>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute gives a link its destination?', 1.00, 2, 'The <a> element uses href for the address. target only controls where it opens.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'src', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'src');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'href', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'href');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'target', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute gives a link its destination?' AND qo.option_text = 'target');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute provides alternative text for an image?', 1.00, 3, 'alt belongs on <img> and is shown when the image cannot load or a screen reader describes it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'title', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'title');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'label', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'label');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'caption', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which attribute provides alternative text for an image?' AND qo.option_text = 'caption');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which heading level is the most important?', 1.00, 4, 'Headings run from <h1>, the most important, down to <h6>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h6>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<h6>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<title>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which heading level is the most important?' AND qo.option_text = '<title>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element is meant for the main content of a page?', 1.00, 5, '<main> is the semantic element for a document''s main content.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Introduction to HTML - Knowledge Check' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<main>', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<main>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<div>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<div>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<span>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<span>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<br>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Introduction to HTML - Knowledge Check' AND qq.question = 'Which element is meant for the main content of a page?' AND qo.option_text = '<br>');


INSERT INTO assignments (course_id, module_id, instructor_id, title, description, instructions, due_date, max_score, allowed_extensions, max_file_size, allow_late, status, created_at, updated_at)
SELECT c.id, (SELECT m.id FROM course_modules m WHERE m.course_id=c.id AND m.title='Getting Started with HTML'), u.id, 'HTML Foundations Reflection', 'A short written reflection on what HTML is and how browsers use it.', 'Write 300-500 words answering: (1) What does HTML describe? (2) What is the difference between a tag and an element? (3) Give one example of an empty element. Upload a PDF or Word document.', DATE_ADD(NOW(), INTERVAL 7 DAY), 50.0, 'pdf,doc,docx', 15728640, 0, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM assignments a WHERE a.course_id = c.id AND a.title = 'HTML Foundations Reflection');


INSERT INTO assignments (course_id, module_id, instructor_id, title, description, instructions, due_date, max_score, allowed_extensions, max_file_size, allow_late, status, created_at, updated_at)
SELECT c.id, (SELECT m.id FROM course_modules m WHERE m.course_id=c.id AND m.title='Forms, Semantics and Practice'), u.id, 'Build a Personal Web Page', 'Create one complete HTML page that applies the whole course.', 'Save your work as index.html. Include a doctype, html lang, head with charset/viewport/title, one h1 and two h2 sections, a link, an image with useful alt text, a list, a table, a labelled form input, and semantic header/nav/main/footer tags. Upload the .html file (or a .zip containing it).', DATE_ADD(NOW(), INTERVAL 14 DAY), 100.0, 'html,zip,pdf,doc,docx', 15728640, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM assignments a WHERE a.course_id = c.id AND a.title = 'Build a Personal Web Page');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Test 1: HTML Foundations', 'Short test on document structure, elements, attributes and metadata.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Test 1: HTML Foundations');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What does HTML stand for?', 1.00, 1, 'HTML means Hyper Text Markup Language.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Hyper Text Markup Language', 1, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Hyper Text Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'High Text Markup Language', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'High Text Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Hyper Tabular Markup Language', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Hyper Tabular Markup Language');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'Home Tool Markup Language', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What does HTML stand for?' AND qo.option_text = 'Home Tool Markup Language');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What is the content between a start tag and an end tag called?', 1.00, 2, 'The element is the start tag, its content and the end tag together.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'An attribute', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'An attribute');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'The element content', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'The element content');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'A declaration', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'A declaration');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'A comment', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What is the content between a start tag and an end tag called?' AND qo.option_text = 'A comment');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element holds information about the page that is not displayed?', 1.00, 3, 'Metadata such as title and charset belongs in <head>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<body>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<body>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<main>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<main>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<footer>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which element holds information about the page that is not displayed?' AND qo.option_text = '<footer>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which of these is an empty element with no end tag?', 1.00, 4, 'The line break <br> has no content and no end tag.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<p>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<p>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<br>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<br>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<div>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'Which of these is an empty element with no end tag?' AND qo.option_text = '<div>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'What should the first line of an HTML5 document be?', 1.00, 5, 'The doctype tells the browser to use HTML5 standards mode.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 1: HTML Foundations' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<html>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<head>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<head>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<!DOCTYPE html>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<!DOCTYPE html>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<?xml version=''1.0''?>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 1: HTML Foundations' AND qq.question = 'What should the first line of an HTML5 document be?' AND qo.option_text = '<?xml version=''1.0''?>');


INSERT INTO quizzes (course_id, instructor_id, title, description, time_limit_minutes, pass_score, max_attempts, randomize_questions, randomize_options, show_results, status, created_at, updated_at)
SELECT c.id, u.id, 'Test 2: Building Page Content', 'Short test on links, images, lists, tables and headings.', 15, 3.00, 3, 0, 0, 1, 'published', NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM quizzes q WHERE q.course_id = c.id AND q.title = 'Test 2: Building Page Content');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element creates a hyperlink?', 1.00, 1, 'The anchor element <a> defines a link.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<link>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<link>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<a>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<a>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<href>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<href>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<url>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element creates a hyperlink?' AND qo.option_text = '<url>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which attribute gives an image its alternative text?', 1.00, 2, 'alt describes the image when it cannot load or a screen reader reads it.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'src', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'src');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'alt', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'alt');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'title', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'title');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, 'class', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which attribute gives an image its alternative text?' AND qo.option_text = 'class');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which list shows items with numbers by default?', 1.00, 3, 'An ordered list <ol> numbers its items by default.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<ul>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<ul>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<ol>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<ol>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<dl>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<dl>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<li>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which list shows items with numbers by default?' AND qo.option_text = '<li>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which element defines a header cell in a table?', 1.00, 4, 'Header cells use <th>; normal data cells use <td>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<td>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<td>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<tr>', 0, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<tr>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<th>', 1, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<th>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<caption>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which element defines a header cell in a table?' AND qo.option_text = '<caption>');


INSERT INTO quiz_questions (quiz_id, type, question, points, sort_order, explanation, created_at, updated_at)
SELECT q.id, 'multiple_choice', 'Which tag is used for the most important heading?', 1.00, 5, 'Headings run from <h1>, the most important, to <h6>.', NOW(), NOW()
FROM quizzes q WHERE q.title = 'Test 2: Building Page Content' AND q.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h6>', 0, 1
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<h6>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<h1>', 1, 2
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<h1>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<title>', 0, 3
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<title>');


INSERT INTO quiz_options (question_id, option_text, is_correct, sort_order)
SELECT qq.id, '<strong>', 0, 4
FROM quiz_questions qq JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?'
AND NOT EXISTS (SELECT 1 FROM quiz_options qo JOIN quiz_questions qq ON qq.id = qo.question_id JOIN quizzes q ON q.id = qq.quiz_id WHERE q.title = 'Test 2: Building Page Content' AND qq.question = 'Which tag is used for the most important heading?' AND qo.option_text = '<strong>');


INSERT INTO examinations (course_id, instructor_id, title, description, instructions, duration_minutes, pass_score, max_score, max_attempts, randomize_questions, randomize_options, prevent_duplicate, auto_submit, status, scheduled_at, created_at, updated_at)
SELECT c.id, u.id, 'Introduction to HTML - Final Examination', 'A graded final examination for the Introduction to HTML course.', 'Answer all questions. Objective answers are graded automatically; essay answers are graded by the instructor.', 60, 60.00, 100.00, 10, 0, 0, 0, 1, 'published', NULL, NOW(), NOW()
FROM courses c CROSS JOIN users u WHERE c.code = 'YCBN-HTML1' AND u.email = 'emmanuelniringiyimaana@gmail.com'
AND NOT EXISTS (SELECT 1 FROM examinations e WHERE e.course_id = c.id AND e.title = 'Introduction to HTML - Final Examination');


UPDATE examinations SET max_attempts=10, prevent_duplicate=0
WHERE course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
  AND title = 'Introduction to HTML - Final Examination';


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which element is the root of an HTML document?', '<html>|<body>|<head>|<main>', '<html>', NULL, 10.0, 1, 'The <html> element wraps the entire page.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which element is the root of an HTML document?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which attribute controls where a linked page opens?', 'href|target|src|alt', 'target', NULL, 10.0, 2, 'href gives the address; target controls the browsing context.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which attribute controls where a linked page opens?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'true_false', 'HTML tags are displayed in the browser along with the page content.', NULL, 'False', NULL, 10.0, 3, 'Browsers read tags but do not show them.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'HTML tags are displayed in the browser along with the page content.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'true_false', 'The alt attribute should describe the purpose or content of an image.', NULL, 'True', NULL, 10.0, 4, 'Good alt text helps when images cannot load and for screen readers.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'The alt attribute should describe the purpose or content of an image.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'short_answer', 'Which attribute gives an image its file path?', NULL, 'src', NULL, 10.0, 5, 'The src attribute points to the image file or URL.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which attribute gives an image its file path?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'short_answer', 'Which tag defines a row in a table?', NULL, 'tr', NULL, 10.0, 6, 'A table row is defined by <tr>.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which tag defines a row in a table?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which element is meant for independent, self-contained content?', '<article>|<span>|<br>|<b>', '<article>', NULL, 10.0, 7, 'An article can stand on its own.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which element is meant for independent, self-contained content?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'multiple_choice', 'Which form control lets a learner choose one option from a group?', 'radio button|checkbox|textarea|submit button', 'radio button', NULL, 10.0, 8, 'Radio buttons allow one choice; checkboxes allow several.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Which form control lets a learner choose one option from a group?');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'essay', 'Explain why semantic HTML matters. Give at least two reasons.', NULL, NULL, NULL, 10.0, 9, 'Graded by the instructor.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Explain why semantic HTML matters. Give at least two reasons.');


INSERT INTO exam_questions (exam_id, type, question, choices, correct_answer, matching_pairs, points, sort_order, explanation, created_at, updated_at)
SELECT e.id, 'essay', 'Describe the steps to create and view your first HTML page.', NULL, NULL, NULL, 10.0, 10, 'Graded by the instructor.', NOW(), NOW()
FROM examinations e WHERE e.title = 'Introduction to HTML - Final Examination' AND e.course_id = (SELECT id FROM courses WHERE code = 'YCBN-HTML1')
AND NOT EXISTS (SELECT 1 FROM exam_questions eq JOIN examinations e ON e.id = eq.exam_id WHERE e.title = 'Introduction to HTML - Final Examination' AND eq.question = 'Describe the steps to create and view your first HTML page.');



-- End of Introduction to HTML course upgrade.
