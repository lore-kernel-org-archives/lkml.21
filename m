Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779200;
	b=PGiMDrxkV6EYcFLNdX8Ksf711GZ4jcPui3eP2umcuhrErff/7cm92tjnn5w4eoVWfrWE
	 Ko+qcEhA68LsIUNcIJS4aUYAFiRo5+yWVmjIerKyy3QyjNqjgeNPnwiRX80+u/2VxIcEL
	 KIDXFHk5+wIxWMHkKDLvorvmYJBh3jUmJEgeH7Eb/QmD0bb1/7UHDh8IG6/Jm/eWMS+tv
	 6k0Q/qNzZW5dLr4IG1ZfpHgaRIrVWfTBKiO/2D9RV9xgad6HDK6VEYWZrXCHp+82O+R3r
	 xjRWnFD7P8qqsdQ1pl+dKjKaSQRe5nVsZzCzSE+R/S3vlSqtCUZZmKWlFbGJq/36erg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
	b=dkTbXXs+dhWqKZTkCcOKE+6T93o8/YkH0yaD4vkn3VE9V1iJ/sH9R4FqqF8Kw6IZct63
	 WV+Co1kNQ+LnICx2s8fiB3WtrU+eyAkhESW6jbFpM7Weos3Xnx4flMJlLoVE6Ch2R6Rfl
	 FoNSoMxfcljB9W1Qr5ZW1veyXmq5nakNFwwusc4Fd38kgXKlcd3koKXssN5zRSB0ECzcF
	 tcc5mggruu0dh5R4gAGs6TGPTMqZIgw85fAIr2afPh+yQ+J2kN+aZV4CH3XEd1ij+HTKl
	 YTjdZBFKc6dZb6IeQSD8COrpDYvCPeaZN9F1h4aNKxwZRcIqR1xaW2Y/ftdTMsOr9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiC2qIuG;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7B3606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 04:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7B3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kiC2qIuG
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f8c4dee3ceso2249165ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798779200; x=1799384000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
        b=kiC2qIuGwpJBT0Zo89disp2zx8C8hAJ0W17pQsxAzTk2yQaIQAbAi6VJGkofawadbL
         Vpx639Ais5YRqK39q4VOlwuG3xM+IA8BfWp81dMcvJPvGJ0VXevV9JZj8COcEP7kzsWD
         kyfFDtRraPMBEPE6kPG+A8ma5aFRQhHUYHiqlvjBf7ZbbYUXuS1bZI7s0mgOnK02wXPc
         SGZQVZnZV7nGRrFM3wgPw5xkVzch1SKdFCu2suHziKtAd4IUHWnm+eLlLfz8QB6cx9bh
         mpOV6bldiu6kAganXHwhFphiqBfL5q5eaCmx4IiaGghRE8VKUU8sMWP0oCRvliJ9DZGj
         Bvbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798779200; x=1799384000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4SdVD0qYMFLu0SWQgcAj1e91HSGFvIQF5e/qL+4SQ5I=;
        b=YJXiR6+LV1Drl58gWepPHoOPWpSasfpUb4mU6bqzrHAfH0TK1ODrJX/aaCgZe7rZWc
         2m0A1Fbz4p9/5tZaRsZ7DfdoOQj/edCmb2Wv2bvtmmqpOlDNjq+jySzkVK3pTniKX/82
         /m9qo0BZutwsLwTkECwa+mo355epbekMkLDVME9ufhXzZYmUzHiH4lgwOl+w/eckhwzy
         Ye1p5YPf5Sr70c0FXkNY8JUiggpAXXqK/73y9WYmjR5mEGaPZNo3YZX8eMeiyJIWpex0
         iwyc54uiWXFWhcN15D0DTVAG2LAUOcxLPFGPIWvIj9BCidEC6HaTHDVen+hp3qOIjXlo
         wFyA==
X-Forwarded-Encrypted: i=1; AL+hErFQCqbls+WlAA0N/b416xHn3UJD4KJf+ABgtg+qjAc1zVxYVFkDg84lirHoduvVvTfos+9c+ors+RojXKA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFU8n3WqdZ3D57rdlXRciPzACQ2ho+YSItMg47WVAsIbZZKXvs
	ECURznBk1wDb9GZvdBDIINbjvc6QZwCEd7zn4mhQRUmxHmfjrM2mbQbT
X-Gm-Gg: AZFdTZcM/7aHWtjp9TB3a5yTHWySi6WzTppcAjjrqw8xMkOiVSoQDYT66RT+9sLSsuc
	adLxV0cB0hcBSFw47Uw5zR+6jz7cKAC1KfRFWkr7QZwgPNavASb0c+K3zdsCKT7+Akf5TkaDw7R
	yjXRXNl+kOEsBcVlzqpy4y4iSIqAH1L+1wNz+fF62cnqtF8qy/DPjeIZvIUe0Xfw7Q90Y8KG/Ej
	4I5ZNvZymSQYlmeoV4VWVN1My+iAqi6i+vg4gyox09o//iCW4XVZG6VF3kBQUltnbIcDAlApv8e
	dg5f9wChIMWRfYOOgO6yy/fBDJIL0zpmVU92dnZJANeXfRD/8ng47vwPim3EcfIexINefiVA9qT
	8fld7GCtDkTvviIE+2J9JwOM0e1TbLS3YmGzLIK5joNtQr4qCVxYCtOC6mGUx8Aqy+1qlCGxGMu
	cjKDWZ+UI9fDzgTra4OTDsBOAWTt/DnCMgH72I5jBwQJSNeO1yg9+PVYYHvZTHKz4WwVfE7VUff
	nvChi1xb/3xkE5L7kdro9vmuG7OVK4m/q9H60X4qLTsGDmoEvLwhZtShCQV5ssU6Nm2H/xZBMMB
	LyBVD2aw7bkhEF6IyhAzJp/6A5VjibONZHmW2cVO6GdacVgCmE2kNQY6V28h9tHmyp7I0Z/hjlw
	YjYbLQMX2n2r8TfVXpGGo0YYVheJERIARX/bXOoorghVmAx8lrndj
X-Received: by 2002:a17:90b:3c0c:b0:3bc:e3ff:46b with SMTP id 98e67ed59e1d1-3bce3ff05c9mr6347667a91.29.1798779199555;
        Thu, 31 Dec 2026 20:53:19 -0800 (PST)
Received: from localhost.localdomain ([61.254.9.10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm61896228a91.1.2026.12.31.20.53.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 20:53:18 -0800 (PST)
From: "Youngung So" <hiroyn7124@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	shuah@kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Youngung So" <hiroyn7124@gmail.com>
Subject: [PATCH] tracing: Require locator type prefixes when assigning filter types
Date: Fri,  1 Jan 2027 13:53:05 +0900
Message-ID: <20270101045305.48237-1-hiroyn7124@gmail.com>
X-Mailer: git-send-email 2.54.0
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

user_events allows custom struct fields with caller-provided type names
and sizes. Its validator setup recognizes dynamic locators only when the
type starts with "__data_loc " or "__rel_loc ". In contrast,
filter_assign_type() searches for those tokens anywhere in the type.
A custom struct name containing a locator token and "char" can therefore
be classified as a dynamic string without a corresponding validator.
With access to user_events_data and an enabled string-filtered event,
filter evaluation can interpret the struct data as an unchecked locator
and read beyond the event record. This was observed with KASAN during
strncmp() in the event filter path.

Require the locator token and its trailing space at the start of the
type, matching the format emitted by trace event field declarations and
the user_events validator setup. Keep custom structs as ordinary fields
rather than treating part of their name as a locator declaration.

Add user_events tests for absolute and relative locator tokens, including
embedded tokens, in custom struct names. Require string filters on those
fields to fail with EINVAL while numeric filters remain accepted. Check
that genuine absolute and relative dynamic string filters still work.

Signed-off-by: Youngung So <hiroyn7124@gmail.com>
Fixes: 9872c07b14e5 ("tracing/user_events: Set event filter_type from type")
---
 kernel/trace/trace_events_filter.c            |  4 +-
 .../selftests/user_events/ftrace_test.c       | 79 +++++++++++++++++++
 2 files changed, 81 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index f76857a5a..8280291fb 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1481,14 +1481,14 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 
 int filter_assign_type(const char *type)
 {
-	if (strstr(type, "__data_loc")) {
+	if (str_has_prefix(type, "__data_loc ")) {
 		if (strstr(type, "char"))
 			return FILTER_DYN_STRING;
 		if (strstr(type, "cpumask_t"))
 			return FILTER_CPUMASK;
 	}
 
-	if (strstr(type, "__rel_loc") && strstr(type, "char"))
+	if (str_has_prefix(type, "__rel_loc ") && strstr(type, "char"))
 		return FILTER_RDYN_STRING;
 
 	if (strchr(type, '[') && strstr(type, "char"))
diff --git a/tools/testing/selftests/user_events/ftrace_test.c b/tools/testing/selftests/user_events/ftrace_test.c
index b9c75202f..31aa61372 100644
--- a/tools/testing/selftests/user_events/ftrace_test.c
+++ b/tools/testing/selftests/user_events/ftrace_test.c
@@ -591,6 +591,85 @@ TEST_F(user, print_fmt) {
 	ASSERT_EQ(0, ret);
 }
 
+static int set_filter(const char *filter)
+{
+	const char *path = "/sys/kernel/tracing/events/user_events/__test_event/filter";
+	int fd, ret, saved_errno;
+
+	fd = open(path, O_WRONLY);
+	if (fd == -1)
+		return -1;
+
+	ret = write(fd, filter, strlen(filter));
+	saved_errno = errno;
+	close(fd);
+	errno = saved_errno;
+
+	return ret;
+}
+
+TEST_F(user, filter_struct_names) {
+	static const char * const names[] = {
+		"struct __data_loc_char",
+		"struct __rel_loc_char",
+		"struct prefix__data_loc_char_suffix",
+		"struct prefix__rel_loc_char_suffix",
+	};
+	struct user_reg reg = {0};
+	char command[128];
+	unsigned int i;
+
+	reg.size = sizeof(reg);
+	reg.enable_bit = 31;
+	reg.enable_addr = (__u64)(uintptr_t)&self->check;
+	reg.enable_size = sizeof(self->check);
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		snprintf(command, sizeof(command), "__test_event %s data 4", names[i]);
+		reg.name_args = (__u64)(uintptr_t)command;
+		ASSERT_EQ(0, ioctl(self->data_fd, DIAG_IOCSREG, &reg));
+
+		/* A struct name must not turn the field into a string locator. */
+		ASSERT_EQ(-1, set_filter("data == \"Test\""));
+		ASSERT_EQ(EINVAL, errno);
+		ASSERT_EQ(strlen("data == 0"), set_filter("data == 0"));
+
+		close(self->data_fd);
+		self->data_fd = -1;
+		ASSERT_EQ(0, clear(&self->check));
+		self->data_fd = open(data_file, O_RDWR);
+		ASSERT_NE(-1, self->data_fd);
+	}
+}
+
+TEST_F(user, filter_dynamic_strings) {
+	static const char * const types[] = {
+		"__data_loc char[]",
+		"__rel_loc char[]",
+	};
+	struct user_reg reg = {0};
+	char command[128];
+	unsigned int i;
+
+	reg.size = sizeof(reg);
+	reg.enable_bit = 31;
+	reg.enable_addr = (__u64)(uintptr_t)&self->check;
+	reg.enable_size = sizeof(self->check);
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		snprintf(command, sizeof(command), "__test_event %s data", types[i]);
+		reg.name_args = (__u64)(uintptr_t)command;
+		ASSERT_EQ(0, ioctl(self->data_fd, DIAG_IOCSREG, &reg));
+		ASSERT_EQ(strlen("data == \"Test\""), set_filter("data == \"Test\""));
+
+		close(self->data_fd);
+		self->data_fd = -1;
+		ASSERT_EQ(0, clear(&self->check));
+		self->data_fd = open(data_file, O_RDWR);
+		ASSERT_NE(-1, self->data_fd);
+	}
+}
+
 int main(int argc, char **argv)
 {
 	return test_harness_run(argc, argv);

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
