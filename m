Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197392;
	b=q6uwrWIoo8+tXc9dPsptt5/7vK6xnK0hhIWB8PpJPp9wZd2/b4ZmFmIq6XoPBv5a3SR3
	 zMko5ZBE4z+/aFCh/bPi6FIxbABsUTPCUhcL7aQJYWKB7HS2knXVwZuVDQmO8xiKlG1Ne
	 2h1RjQGdJpthLuHYmJxiIWq83Ea8YNvZRri0tEZDSDo6ymS2gY1e+ChUrnFGigaBlirTT
	 f1jPMrOhMrnn02i9d4+ZttEG8xbrZZClRqxc52ERUZzXtYb9waPWqroveRhxjB2HNMeec
	 +PnlRT6rEGX4Q1/PqNTl09mnLKr8hyfmWRWioPoK2rSCBhWmpitfXNEzdbj3LUeSAzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197392;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bqdfeKWMoO2jy4ZYPMAVqgKI1BK1Blqnw5fYSY1G8nc=;
	b=2unrIvMYNLGEXr+bFebnn7v+EQT5IFCs3P1hkTY4oBwwDC8cQpsaZTnBMM6UOl/cgT4a
	 fIwDi1DfOKyOlPhfKdYOPRhWi3eYSzqO2e8l49AVHfO3P9MlS1zeDgrwUcSqZrg8KBcWf
	 owDiWAEzPTEX1pdmGLwLYQ9E7Iltq/pb4Z3zpkOeQK+hwD/PfOmCUU8zdzZfQF3kX1C2N
	 pRtPD4rxO3gpu5QjqkxLJ7HUZA6+UYuFNUHJGxGMmQsYW029lO4oSJ5enNqAew98BXZ30
	 aAuNtI5OfVlJdfHfgmAy5sMsPMzo9QDbd4HpdmMNVo/C2EAbLeEobnevHZy+acT6Cfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNPhWTGH;
	arc=none smtp.remote-ip=91.218.175.102
Received: from mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029FF606A69E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 029FF606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RNPhWTGH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LWY+tHGgztSVl/1m/wZOag3GZhkzqxZeiVWtMTA8rCs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797197390; v=1; x=1797802190;
 b=RNPhWTGHQCWNbD87CRvrH2KJ5MB4rmHvR+K3J6WAvhXNBvXvr9WY8fQxY4lAV0yX2LzD9+Mu
 ZtgrwRSyUvmRSy6JRFaovjPLywGqonhm68+0Da54A1BOJaVub9GfEpfmU8P3hnDrlLfUsvh6jnF
 f8ndtve06D1VPBrWUZrY9L/U=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ab91431575a2deae;
	Sun, 13 Dec 2026 21:29:50 +0000
X-Mizu-Trace-ID: ab91431575a2deae
X-Migadu-Flow: FLOW_OUT
From: Denis Benato <denis.benato@linux.dev>
To: linux-kernel@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org,
	linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	"Benjamin Tissoires" <bentiss@kernel.org>,
	"Jiri Kosina" <jikos@kernel.org>,
	"Luke D . Jones" <luke@ljones.dev>,
	"Mateusz Schwartz" <matthew.schwartz@linux.dev>,
	"Denis Benato" <benato.denis96@gmail.com>,
	"Jonathan LoBue" <jlobue10@gmail.com>,
	"Khamunetri Clark" <khamunetriclark@gmail.com>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	"Joshua Leivenzon" <hacker1024@users.sourceforge.net>,
	"Nathan Chancellor" <nathan@kernel.org>,
	=?UTF-8?q?Rebecca=20Mara=20M=C3=BCller?= <rebecca.mara@posteo.de>,
	"Ivan Levchenko" <me@livan.pro>,
	"Corentin Chary" <corentin.chary@gmail.com>,
	"Hans de Goede" <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: [PATCH v18 08/20] HID: asus: add triggers inner and outer range configuration
Date: Sun, 13 Dec 2026 21:29:10 +0000
Message-ID: <20261213212922.68817-9-denis.benato@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213212922.68817-1-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ROG Ally devices allows configuring inner and outer ranges for triggers
buttons on the back: allow userspace to configure the sensitivity by
exposing sysfs attributes.

Signed-off-by: Denis Benato <denis.benato@linux.dev>
Co-developed-by: Luke Jones <luke@ljones.dev>
Signed-off-by: Luke Jones <luke@ljones.dev>
---
 drivers/hid/hid-asus.c | 126 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 126 insertions(+)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index 472b30af4378..656566083597 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -109,6 +109,11 @@ MODULE_DESCRIPTION("Asus HID Keyboard and TouchPad");
 #define ASUS_ALLY_INNER_THRESHOLD_MIN 0
 #define ASUS_ALLY_INNER_THRESHOLD_MAX 50
 
+#define ASUS_ALLY_TRIGGER_RANGE_LOWER_MIN 0
+#define ASUS_ALLY_TRIGGER_RANGE_LOWER_MAX 50
+#define ASUS_ALLY_TRIGGER_RANGE_UPPER_MIN 70
+#define ASUS_ALLY_TRIGGER_RANGE_UPPER_MAX 100
+
 /* Spurious HID codes sent by QUIRK_ROG_NKEY_KEYBOARD devices */
 #define ASUS_SPURIOUS_CODE_0XEA 0xea
 #define ASUS_SPURIOUS_CODE_0XEC 0xec
@@ -942,6 +947,11 @@ static struct ally_prefs {
 	u8 left_outer_threshold;
 	u8 right_deadzone;
 	u8 right_outer_threshold;
+
+	u8 left_trigger_min;
+	u8 left_trigger_max;
+	u8 right_trigger_min;
+	u8 right_trigger_max;
 } ally_prefs = {
 	.lock = __MUTEX_INITIALIZER(ally_prefs.lock),
 };
@@ -1502,9 +1512,113 @@ static const struct attribute_group ally_right_joystick_axis_group = {
 	.attrs = right_joystick_axis_attrs,
 };
 
+static void ally_trigger_defaults(void)
+{
+	guard(mutex)(&ally_prefs.lock);
+
+	if (ally_prefs.initialized)
+		return;
+
+	ally_prefs.left_trigger_min = ASUS_ALLY_TRIGGER_RANGE_LOWER_MIN;
+	ally_prefs.left_trigger_max = ASUS_ALLY_TRIGGER_RANGE_UPPER_MAX;
+	ally_prefs.right_trigger_min = ASUS_ALLY_TRIGGER_RANGE_LOWER_MIN;
+	ally_prefs.right_trigger_max = ASUS_ALLY_TRIGGER_RANGE_UPPER_MAX;
+}
+
+/* Indices into ally_trigger_limits[], in the order the MCU packet takes them. */
+enum ally_trigger_limit {
+	ALLY_LEFT_MIN,
+	ALLY_LEFT_MAX,
+	ALLY_RIGHT_MIN,
+	ALLY_RIGHT_MAX,
+};
+
+static u8 *const ally_trigger_limits[] = {
+	[ALLY_LEFT_MIN]  = &ally_prefs.left_trigger_min,
+	[ALLY_LEFT_MAX]  = &ally_prefs.left_trigger_max,
+	[ALLY_RIGHT_MIN] = &ally_prefs.right_trigger_min,
+	[ALLY_RIGHT_MAX] = &ally_prefs.right_trigger_max,
+};
+
+ALLY_CAL_FUNCS(left_trigger_range_lower_limit, ally_trigger_limits,
+	       CMD_SET_TRIGGER_RANGE, "trigger ranges", ALLY_LEFT_MIN,
+	       ASUS_ALLY_TRIGGER_RANGE_LOWER_MIN, ASUS_ALLY_TRIGGER_RANGE_LOWER_MAX,
+	       "left_trigger", "range_lower_limit")
+ALLY_CAL_FUNCS(left_trigger_range_upper_limit, ally_trigger_limits,
+	       CMD_SET_TRIGGER_RANGE, "trigger ranges", ALLY_LEFT_MAX,
+	       ASUS_ALLY_TRIGGER_RANGE_UPPER_MIN, ASUS_ALLY_TRIGGER_RANGE_UPPER_MAX,
+	       "left_trigger", "range_upper_limit")
+ALLY_CAL_FUNCS(right_trigger_range_lower_limit, ally_trigger_limits,
+	       CMD_SET_TRIGGER_RANGE, "trigger ranges", ALLY_RIGHT_MIN,
+	       ASUS_ALLY_TRIGGER_RANGE_LOWER_MIN, ASUS_ALLY_TRIGGER_RANGE_LOWER_MAX,
+	       "right_trigger", "range_lower_limit")
+ALLY_CAL_FUNCS(right_trigger_range_upper_limit, ally_trigger_limits,
+	       CMD_SET_TRIGGER_RANGE, "trigger ranges", ALLY_RIGHT_MAX,
+	       ASUS_ALLY_TRIGGER_RANGE_UPPER_MIN, ASUS_ALLY_TRIGGER_RANGE_UPPER_MAX,
+	       "right_trigger", "range_upper_limit")
+
+static struct device_attribute dev_attr_left_trigger_range_lower_limit =
+	__ATTR(range_lower_limit, 0644, left_trigger_range_lower_limit_show,
+	       left_trigger_range_lower_limit_store);
+
+static struct device_attribute dev_attr_left_trigger_range_lower_limit_range =
+	__ATTR(range_lower_limit_range, 0444,
+	       left_trigger_range_lower_limit_range_show, NULL);
+
+static struct device_attribute dev_attr_left_trigger_range_upper_limit =
+	__ATTR(range_upper_limit, 0644, left_trigger_range_upper_limit_show,
+	       left_trigger_range_upper_limit_store);
+
+static struct device_attribute dev_attr_left_trigger_range_upper_limit_range =
+	__ATTR(range_upper_limit_range, 0444,
+	       left_trigger_range_upper_limit_range_show, NULL);
+
+static struct device_attribute dev_attr_right_trigger_range_lower_limit =
+	__ATTR(range_lower_limit, 0644, right_trigger_range_lower_limit_show,
+	       right_trigger_range_lower_limit_store);
+
+static struct device_attribute dev_attr_right_trigger_range_lower_limit_range =
+	__ATTR(range_lower_limit_range, 0444,
+	       right_trigger_range_lower_limit_range_show, NULL);
+
+static struct device_attribute dev_attr_right_trigger_range_upper_limit =
+	__ATTR(range_upper_limit, 0644, right_trigger_range_upper_limit_show,
+	       right_trigger_range_upper_limit_store);
+
+static struct device_attribute dev_attr_right_trigger_range_upper_limit_range =
+	__ATTR(range_upper_limit_range, 0444,
+	       right_trigger_range_upper_limit_range_show, NULL);
+
+static struct attribute *left_trigger_attrs[] = {
+	&dev_attr_left_trigger_range_lower_limit.attr,
+	&dev_attr_left_trigger_range_upper_limit.attr,
+	&dev_attr_left_trigger_range_lower_limit_range.attr,
+	&dev_attr_left_trigger_range_upper_limit_range.attr,
+	NULL
+};
+
+static struct attribute *right_trigger_attrs[] = {
+	&dev_attr_right_trigger_range_lower_limit.attr,
+	&dev_attr_right_trigger_range_upper_limit.attr,
+	&dev_attr_right_trigger_range_lower_limit_range.attr,
+	&dev_attr_right_trigger_range_upper_limit_range.attr,
+	NULL
+};
+
+static const struct attribute_group ally_left_trigger_group = {
+	.name = "left_trigger",
+	.attrs = left_trigger_attrs,
+};
+
+static const struct attribute_group ally_right_trigger_group = {
+	.name = "right_trigger",
+	.attrs = right_trigger_attrs,
+};
 static const struct attribute_group *const ally_cal_attr_groups[] = {
 	&ally_left_joystick_axis_group,
 	&ally_right_joystick_axis_group,
+	&ally_left_trigger_group,
+	&ally_right_trigger_group,
 };
 
 static struct attribute *ally_config_attrs[] = {
@@ -1539,6 +1653,7 @@ static int ally_prefs_setup(struct hid_device *hdev, struct ally_intf *intf)
 
 	ally_vibration_defaults();
 	ally_joystick_defaults();
+	ally_trigger_defaults();
 
 	scoped_guard(mutex, &ally_prefs.lock) {
 		if (!ally_prefs.initialized) {
@@ -1860,6 +1975,17 @@ static int hid_asus_ally_init(struct hid_device *hdev)
 			if (ret < 0)
 				hid_warn(hdev, "Failed to restore joystick thresholds: %d\n", ret);
 		}
+
+		if (ally_prefs.initialized && ally_prefs.user_cal_support) {
+			ret = ally_send_calibration(hdev, CMD_SET_TRIGGER_RANGE,
+						    ally_prefs.left_trigger_min,
+						    ally_prefs.left_trigger_max,
+						    ally_prefs.right_trigger_min,
+						    ally_prefs.right_trigger_max,
+						    "trigger ranges");
+			if (ret < 0)
+				hid_warn(hdev, "Failed to restore trigger ranges: %d\n", ret);
+		}
 	}
 
 	hid_hw_power(hdev, PM_HINT_NORMAL);
-- 
2.47.3

