Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186636;
	b=AmZ0LzCv8SJSWdhvB7k2ClE6rZgyDjqEuXi0tEPpWH2ckzwoFcsBrhduJVxceid+YPm8
	 UEmAnDxaoSRlmkq91QMIUm8IhFf1zy8Tmr0ELLoEvvSRpDvrLk7UzIeIErFQE33bJYo61
	 jqVzUn9bKXMN0CbLKejUup8lGwkq3KGSsyFgNEiJBNbzqVba7HP44F/z8hVRgVg9kJ3Yk
	 +TaZRrGzASL1qoCJGjpdmUv4XpxEZ5Nj7pkglBF87efMfocJj7OcxNKn8rBHP9VFiZWYe
	 gflPF7oUl7hHyg8UtwyHgx91hSGHMZZdqOFLBn5sO5zu9f76lvzOr74qDTlnkI5krvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
	b=RX2UPwbFFIKLZj4wYNg10w0JxuNRoA9Y+8boqz9BAx1Qt/233KqEhDE2v2pNsPj3Foli
	 wvngKTH7N1hc593DmG3W9NI+CuW0D6FdclkZVjv/yBiLWX0ofAHRXxuUXMZmU70/n3YAO
	 pW/oRkMbi14SlAjURrDuMQMgcjjmY2LJmsOIOapZNtvACWP6mWJIBixu2RLXY78cMpBD+
	 0PODR4UjedZRqsoLZXJUyYmUrz++M421Tgs5EEbgOtp5y6ZwKwoDRviaCmF0ANdPCRDEa
	 zjltA8/Z8hkVJMsSSh6ci5+k3e33b0RwVAyftU9zami9XfqwMikSrpFZSqb60iaYQyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb+z71G+;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F030606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F030606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jb+z71G+
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1d46385cc95so9107c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 00:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798186635; x=1798791435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
        b=jb+z71G+IzYTIpTS3LTsCg70xzxKS2Js0VWth82rY4HZP4BidqSMyZqBHvEwrRP9m6
         zqnQkMAxNikYYzgLmeNoBteAv76+ZzFc8i5hC60L3brlzNuzBmWW++aWhA1UczteBYHp
         Fl9n8Mr1BLUUNswNVR0uhQcHZMbUXulv4fwFjD8O0S4Skx7NdwlVvdAgXS/Gn5bcdLTv
         jWwuw275q7q9q88L0mj4Hb7dhOT37NT8Abs5beoUTzByuY5TJmzou9Fu7F5ff0JbHZaZ
         jDJXBuDJA5AaB5W40/65HFbDmzKtTaEtrqTpAKmupI8+axZxegJMLkyZVqW7js2MasrJ
         IRyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798186635; x=1798791435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GVT/qgYWvP/l+1mGhPhq0+R6lbc2DNpnliJm3SbQ1DQ=;
        b=fEocOOQ4/+VaBe6R/onKFs2poq7seujv4V/CdfsQnqIHL1nFevTwO9rlPPOkbDQcRb
         R1vbfnk8935XLEVTXfNrYwZkS1BVqc8iL6x5JhmIvs4IjTHxK3/fKoUhRm2X5viZSpfX
         lH55x8dYugbmEc3OXN/EaOW9eR3KzYtNHwnShdJHG3Y/35YeMVXb6go4Rtdl8JptJNn0
         SsNY4WP1kt6oskFxfYisOX2/BCzWy9QvHfncp91zDU9PqCewXvKXhvkCadaEzc5C0phB
         3S2RvKLaP/F9ERY4pukUWuCNgjacl71HyZh1zXJ27//5Y3xwg2qTPvRNAuGIjxFGn2mW
         ECQg==
X-Forwarded-Encrypted: i=1; AL+hErGy9Vsm1+7nwFVHFj9wDusMM0HFrFBz+jC9XeBUR4OyZNyAYS6ygZEhyHmxDn0gaZij7bxsuL7DqiExlXI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOXP097t/S3UEM6kBI6GAogNDE5gcUz3ZRq4xZzaikOuHJ9Oal
	L5W2ZqRAz4OaWCq6wy69G5RltDGPFKFHcz349708NfDbGXZB2f5WrHJq
X-Gm-Gg: AZFdTZeQcdqCGJJE1nZtX78pk5OyuoGEzo29icgVVy1SzxrR9xq/52buE31uIxjUATE
	cUS2uo6TPleyBLn5lSkcHjaVwvMEnnJ1QqVtSy2Yxg0pJn7UnLKzLEONMx+/SKKegUXMjknkH9K
	XM3eLBwNu28TgRCquv2DCsDrpJ6O1ttlKkBts36lA3BvIcinyyGM0x5nvvCkLj8obuTXqFcCUOk
	5YVlqXfB0/+ZJ3ddtByXTYS4behZvDTznnc+bDPV9s/135+or3Xkozq0wTJIOYWSpu8L3yOwGbn
	EHnxCcrvV2GsNy0RHlGn08/b58Ko0g9ISVIGS/7bMyWE8ra32KFMyg+eqDmpgvCkUDH7TVYtZvI
	a7wzBUa39ZlAmwkBgZHImqzwvhXBGv+/p1AJrowRAIe4dD6qCYyzRDgDIn4cCx+a/F8dMClf4G0
	DGlmE8/XT8MQGwLRT331uWXH20O8v6f2TW3sl4XhREWt8HeSOX+6g7XuQNWO34P5/g9JGgEE50D
	Rf5mn+vh6u1dO2UJz0ujERCPk/m+U8ohsAX/NHJKQAD7ENLaXk3QjCdNvYOWEAhmsvxv+Qaoo4r
	1KAG8pjitnMnRs8OHB3jX57RzJxb3l+A3V8IFMwMlHzV1y9T9mqK/HfTJerZPrUbVYYtmfoI4w1
	yvKJIPx9XzfULVa1BgXSOmtI46CFClQi06R/uspG6qHgwUfnLZcvcSYmTpK49Hr8vfF9SOxPHRS
	9xDg==
X-Received: by 2002:a05:701b:4188:20b0:1c6:fb26:83be with SMTP id a92af1059eb24-1c9b8187a7dmr10596176c88.18.1798186635226;
        Fri, 25 Dec 2026 00:17:15 -0800 (PST)
Received: from localhost.members.linode.com ([2400:8905::2000:ecff:fee4:9a8a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm57813744c88.5.2026.12.25.00.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:17:14 -0800 (PST)
From: Rojar Smith <rojarsmith@gmail.com>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nls: cp950: fix uni2char() for U+0080..U+00FF
Date: Fri, 25 Dec 2026 08:17:07 +0000
Message-ID: <20261225081707.1881-1-rojarsmith@gmail.com>
X-Mailer: git-send-email 2.43.0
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

nls_cp950.c has no Unicode to charset page for U+00xx, and uni2char()
emits the low byte as is for the whole range. That is only right for
ASCII. U+00B7, for example, is 0xA1 0x50 in cp950 and char2uni() decodes
it that way, but uni2char() returns the single byte 0xB7, which is a
cp950 lead byte.

As a result, a name on a vfat filesystem mounted with iocharset=cp950
does not read back as it was written:

  created:                33 a1 d1 34 2e 74 78 74   (3, U+00D7, 4.txt)
  listed after a remount: 33 d7 34 2e 74 78 74

The name on disk is correct. If the stray byte and the byte after it
form a valid cp950 code, the listed name decodes to another character.

Seven characters in this range exist in cp950: U+00A7, U+00AF, U+00B0,
U+00B1, U+00B7, U+00D7 and U+00F7. Add a table for them, generated from
the charset to Unicode tables in the same file, and return -EINVAL for
the rest of U+0080..U+00FF, as nls_cp936.c and nls_cp932.c do. Callers
then use their normal fallback for characters that cp950 does not have.

Tested with User Mode Linux on a vfat loop mount: names containing
U+00B7, U+00D7 and U+00B0 change after a remount without this patch and
stay the same with it. The seven characters also survive a round trip
through uni2char() and char2uni().

The problem was found, and the fix, the test and this changelog were
written, with the help of an AI coding assistant, by comparing the
kernel tables with Python's cp950 codec.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Rojar Smith <rojarsmith@gmail.com>
---
 fs/nls/nls_cp950.c | 36 +++++++++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/fs/nls/nls_cp950.c b/fs/nls/nls_cp950.c
index e968aa801..2e170d2d1 100644
--- a/fs/nls/nls_cp950.c
+++ b/fs/nls/nls_cp950.c
@@ -9288,6 +9288,34 @@ static const unsigned char u2c_FF[512] = {
 	0x00, 0x00, 0xA2, 0x44, 0x00, 0x00, 0x00, 0x00, /* 0xE4-0xE7 */
 };
 
+/* U+00A0..U+00FF, inverse of the c2u tables */
+static const unsigned char u2c_00hi[256 - 0xA0][2] = {
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xA0-0xA3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xB1}, /* 0xA4-0xA7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xA8-0xAB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xC2}, /* 0xAC-0xAF */
+	{0xA2, 0x58}, {0xA1, 0xD3}, {0x00, 0x00}, {0x00, 0x00}, /* 0xB0-0xB3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0x50}, /* 0xB4-0xB7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xB8-0xBB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xBC-0xBF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC0-0xC3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC4-0xC7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xC8-0xCB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xCC-0xCF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xD0-0xD3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xD1}, /* 0xD4-0xD7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xD8-0xDB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xDC-0xDF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE0-0xE3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE4-0xE7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xE8-0xEB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xEC-0xEF */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xF0-0xF3 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0xA1, 0xD2}, /* 0xF4-0xF7 */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xF8-0xFB */
+	{0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, {0x00, 0x00}, /* 0xFC-0xFF */
+};
+
 static const unsigned char *const page_uni2charset[256] = {
 	NULL,   NULL,   u2c_02, u2c_03, NULL,   NULL,   NULL,   NULL,   
 	NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   NULL,   
@@ -9415,9 +9443,15 @@ static int uni2char(const wchar_t uni,
 		if (out[0] == 0x00 && out[1] == 0x00)
 			return -EINVAL;
 		n = 2;
-	} else if (ch==0 && cl) {
+	} else if (ch == 0 && cl && cl < 0x80) {
 		out[0] = cl;
 		n = 1;
+	} else if (ch == 0 && cl >= 0xA0 && u2c_00hi[cl - 0xA0][0]) {
+		if (boundlen <= 1)
+			return -ENAMETOOLONG;
+		out[0] = u2c_00hi[cl - 0xA0][0];
+		out[1] = u2c_00hi[cl - 0xA0][1];
+		n = 2;
 	}
 	else
 		return -EINVAL;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

