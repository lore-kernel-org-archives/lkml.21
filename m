Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307187;
	b=BejxDNMExSChpsbiJUQhvxvcHb1TMhCqjDctexBKHYqD01PG2NfDNmS1shHDzu48qeip
	 Odf990uLvETWHy4m3ThdG0CSG48A7GzkSQ1O7Q0hFAapKnUIVjSPb+MISprXsDFTY7hkV
	 d6M2PrS0vF+3x5/Y5rPUWOyK+yL5Z+K1dHftXBcOibbS7dgoMoVItLRFmyQHph0hPcbdE
	 kDrXIlWqL3AgUMkuLip4We6iowMimMWwp77T7qfWlXswf0i7eWvPKTi9VGKXv2ajE2WCC
	 aRBA+DkZyTIRezXlnjCofPpfhzMBdvV+oNbjOS0Ei2yxObhyFMToZQF+s5muAkBB3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
	b=1rZDmwJxk8rf9cmJ1zs+abAiZ1RafAiefQ4c5aF3zUXdwCW09YQbyt8i3EqxhRrJKmSS
	 ldeaoXlVabW9UYleK0Ci4PYTgcqBOgs1gzqY61Z7tiGZ6p+ip3JulpSveFtGL8NNqdq9G
	 DwYxNpXZlw9sQBbpiIMMmx4oPq5rYmcTdImLyUHcLobGyLPJHwoU/Z4FMX+s0PL7GC0nr
	 zFtqeVpbE5LxHubWu4NcoZe4uBFQCdlwJCglS7Mc8OWjU17HUQ7K5VX3mFQpFfnEw13yV
	 Ao/QenyuNZjTg9r6VHbSxOYT84WxGa/rKijO5QtzSlLemaAt4+vOJuvL6E4uX7vV0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ylv0/KaB";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC025606A333
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC025606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylv0/KaB
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so910222f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307185; x=1796911985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
        b=ylv0/KaBQYK9UO3/grlQELH7caRc4BNddxCxJidQKvCa+oDTi6iH+BSyhX6pwgfwsq
         TWIpboSaTUDmHVEDYXkEpPFuZs8UaXMYD5EbI+yNGR4kbdaRSDw3uCF22GbSIZ42mJGZ
         biPUvevPcGLWdQfg728Jh82TmbrPY7Q6Hg+wNntuDs+6vrG+K4iq8M/n743MqlhHQbcP
         QPfQ3K3GFQGqgKsBKy4BIDessl6n7E0Nf26rsGNJi6KhTGJCJn6u9rLONXXEYpn0xBRx
         wDLaAU3Yuvuh01PiKDlnRE14phY0qjDM6ww82dq1f+DL49JbzbntekZuZ3DBDBS7VWYB
         h0oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307185; x=1796911985;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qssur+tkpZuYKaxYnk7KT/t10UfDNJAorVpIDkzEDvA=;
        b=xSnUy9MUhoraEyndS8PVccjlxM1HMGv0wcBcHdqV8pwl/aAckNhvo8ttzkfbbkRAQ8
         CWJAaP5a0qu+2JM3awTAdUg3/7oX7QOh84tbkg1nGhH/lxwCS77TltNzvTsz6ktpenRV
         EUIPVCPrhklLEVhvaIcZAshH5AhI/9oj50SHsHSPNsasgO3QEptL3CPZ/zwj6TnBS+YY
         5JVnoQq1kDrWNzi80mqps3I60T5UpS5MjDAbIUsF7Rl8gzpY1YWJIeAAdSovlB7OzusI
         NgXaiazrC1p5LtiyluRGPsqRXSlr1LOX3Qd+qmB6efmWVpwZOdlsqDrJXZ+tsXK4lSGp
         90Wg==
X-Forwarded-Encrypted: i=1; AL+hErH42U5p0HhMlez/tP8lKQ+btEQ4fxdWMS6cKa6ztDHA3iS5Ip44Vh8aLgVweL71vmBRTdC9ZTZiuqvvxOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DmadVQ3WHCBUgYZHbXTsqyXjKkcUabNT4oSdn8JjVjjR3E1qJ
	02s11HV6RvXeD5yaadfwphsy+wb+IN0uUvjZZxj3rZuioX5hoF1jS0//
X-Gm-Gg: AZFdTZe7/2wS98qeMWpzb1HlK55TS7Et6J9xafitxTAl0FVxixbi0cOXB+35OEWLsk/
	0fBv2RwFbyram2KP/dvS94Tt3Ze5IwIav36diM0WwQDFLt/E5PP/GqZIzIkFRmbd1pAZG1i2Qq2
	6rgMRBJ6TJ5E53SBfzb0EdbRoT+N1ZPS68KLK5tJlvM7j0M9zY6RE0QbP5JW3+CVmNtM9/gKXxR
	ihS+SSYRx6MXQzDcNNFdtFXyWVfz+RC8Kp4Dp3HCN2XaZKaeS9Vw1lUuKOo6RZkBBDfVhgTmddH
	1e9j2MSs6PgkZZDdF80l0mXM18iQqTJWsGFnMDHotktIkunF7mSy1mCkEWOiur1dI6cnflJHW5b
	C9wB5ld9oAAzZZ01s24xupwWuXitiaTuxz4Y/tnBtlVUyRIDT0xXfth6PeSsGPRNqcRvddPGLrY
	MdUusuE4qlKSKVRIDLra7gspB+dQcBS70DnHgAx5DW1FxwYQh7IUyCJCYjtvuUznNr+yvjIUhN1
	uJJbcnHUH8BJ/TJn4jUeXDUlTlgLIcnKFQnON/ErgJQNh+5d5Jh12f+tT8Nn9ZUSStRpDqoxqzx
	TNAWsfg3+X/KFFd7mTvc1CqJDeULmD87Wnzn7rf4BRGqhNcqqWD3rJEvAaGEkVdVtVw=
X-Received: by 2002:a05:6000:290c:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4cfa9915e1bmr4039548f8f.4.1796307185113;
        Thu, 03 Dec 2026 06:13:05 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm6460162f8f.59.2026.12.03.06.13.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:13:04 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Antti Palosaari <crope@iki.fi>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] media: rtl28xxu: require both TDA18272 ID bytes when probing
Date: Thu,  3 Dec 2026 17:12:58 +0300
Message-ID: <20261203141258.37538-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The TDA18272 probe in rtl2832u_read_config() reads two bytes from I2C
address 0xc0, and the comment says the expected ID is 0xc760. The
check, however, accepts the tuner if either byte matches:

	if (ret == 0 && (buf[0] == 0xc7 || buf[1] == 0x60))

Tuners are probed in order and the first match ends the probe. The
TDA18272 check comes before the R820T, R828D and Si2157 checks, and
the Si2157 is later read at the same I2C address and register. A
device whose reply matches only one of the two bytes is therefore
taken for a TDA18272. The driver has no frontend or tuner support for
the TDA18272, so frontend attach fails with -ENODEV and the device is
unusable.

Require both bytes, as the two-byte TUA9001 check above already does.

I found this while reviewing the driver with Claude Code. Not
reproduced on hardware; compile tested only (W=1 and sparse).

Fixes: 5cf6631e52ac ("[media] rtl28xxu: support for the rtl2832 demod driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/media/usb/dvb-usb-v2/rtl28xxu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
index d2957e4bf..b13a5ed0c 100644
--- a/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
+++ b/drivers/media/usb/dvb-usb-v2/rtl28xxu.c
@@ -501,7 +501,7 @@ static int rtl2832u_read_config(struct dvb_usb_device *d)
 
 	/* check TDA18272 ID register; reg=00 val=c760  */
 	ret = rtl28xxu_ctrl_msg(d, &req_tda18272);
-	if (ret == 0 && (buf[0] == 0xc7 || buf[1] == 0x60)) {
+	if (ret == 0 && (buf[0] == 0xc7 && buf[1] == 0x60)) {
 		dev->tuner = TUNER_RTL2832_TDA18272;
 		dev->tuner_name = "TDA18272";
 		goto tuner_found;
-- 
2.56.0

