Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798825649;
	b=f01VC4rxludFG5QOUFCGASH814JWOhgIObfFDkiYv5BE712tvfnF5muEhCi1AwJjIqSA
	 +xyOTQOZ09CDYt4+cmQUc5hnotl0hrsSe6/7kwoKgTd7Y0EElYjqxuv1GCYTJ4edt6mCq
	 dCf8ao5IZseIls7QhNawkaMPaT6CjFSd/qE0pAS3BZ+UW4MkMn7/2rVzP3z/EUOTpJYQK
	 Bh74oKKgyZZlmJCYQyMRYx/rs4dccienQi87HAw4LcJWaGMK98GiMZ/q8Tx/0wYrdSUb1
	 mFCMITUrYb3omP0xo0n0XvkamELxuAPK/3xc4woVAwLdTiSYbr8xwJJF7fO0hcL/r4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798825649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
	b=bVX/EVLX2DjBs5WTu3yk4M1nZb3Xuo1ftXTVvXic+ZTgseKyIlzHFY36Y3OKkDT9EXTN
	 oItmuahjCApXnfoM5XWiUYP/KRS9A+H0sQHYFcXJ25N67ZIhUd1EFEv6NXX1GMnc0/Eq+
	 xFC880updPU0s8F/DYcpMQz5NZy3E4TrB/pz0ppzwGm16UHYHKy0YkAxR66QYZHSDEOCY
	 xPvwFKNQ+8saHxuyEhR4An8j7mHTd6fuCz/kA3sx1jujj0ukXMJM5Pk2D+pdz0DFEA6mE
	 ImiPpUFIakK6mQ/2yglxFrkSzb51WanoPDhthH1L8fds88lty3xJz8DhnvyBlKT19hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOy3pdXj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A651606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 17:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A651606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOy3pdXj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so59296985e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 09:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825648; x=1799430448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=wOy3pdXjzLqOzETlyuhUripHhjCIkwS4ZfS3207DK0kYrFFm4Rqgs+USKnqC867HkT
         6zDR10FXF1cwc/u//GBgRgJp62aGoW3UINMkAq2H9vjuAhQ3WbK0J5ugibcwHTJ1pcEL
         I6JJlPZLUccZCow1GqPmZVG99TpT0p3rxl2UyT6/VZeMvi+Q54HETxiGPvoYjtRCz5Wb
         u3CJlv8up4UsjYXeO2wfQLsXligExsT9u98UQgHPIHuJK2yh3vDPOMW5R3COUQFKp3tp
         o8r8J8i7fS/gCNYMyOJFrAMyWCxmYtn5IPLPn6PIfmUAnUX3pIZo2TCWTLlyMwpWpGql
         AyyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825648; x=1799430448;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=DS0pm59Q0LfjF8aaOKsVsbpbOMJgq7QCUCG5wfInDlUJbnGIJjSJkErKOEhUMTprku
         uS0+Sivu/vfjYxMc7YRa+ZwVXZppq7zO2XYjgDvji4fZRFca0CfF6kxsHLzEbzcrehiy
         4KzUY1zja8I83A7FlWJ0UICB+BShapyXlC3lbJCUacoy96OL/ezpaEEfJFrAw6E2PsBE
         80Lfso9hTXVpwrt/skXk63l+rCz+7gzaBADjWcaQX0OD1bUssAtOQ+JE2W1cRHfSffAj
         lr9GG+32LDdYXUdam3ZHmIO8vHZeOkyZOfDIsIhQNYI0SYYapYfqs4XVMWpniF+pwkbp
         L2yA==
X-Forwarded-Encrypted: i=1; AL+hErEBXVNeKPQhj+qldnR15cJv0Ju6e/9ns+UM1ikJMhz/Ini2Y+Q9We6BylG+E2emLJzqeV+f2a4alR21+PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJCMxdi7tJ7Ex8Gk7nV58pU9gtsYlrqI9Twt4diOhfJ/DtliuE
	UsFrWF4E23mMbxQC7TTRdifkG/y5KuH4WpIf//oz5JbtS9t0LvP0Q2L+
X-Gm-Gg: AZFdTZePE+8gPrQgNXSbes5hT5dzYQP9XlhxeSeNUq12lz3cfN4oPrZkKRFCUwZuCRM
	BrUOZ2Mg8HrZwAvSFiJ+pgNf8zKdUAaRhLio+EwtMOrEWWQQtn+WWXIC3knwEjUbK/efSJVaCc3
	aEbIwQUf5rGrAeaUHGB4Ki8wdBLpofdbbcL2nMq7TkoFpE2R18PURBHgQWruOjnwKjoikc/4wUi
	iQu8L8XMaOMX6pfMnNc1W34zYwhddclqGvaGfGAsAa2Ri9LTsd/xO5Gp81Dir1iklH0f1gTB4J/
	pD8JYF+L9OtMsIwI1PqOn+5+4UAFBuw4smtWY/b2wf/pXVgGd0kbjgX6QyV9MHvI4mzylwpCDJw
	FtdoPJJnsEmgb7rAfcIXL0U+lM2duPIRYqzud3rFrF6J4bdiAL2UUkRTHLUmhQBI6kjTJ8LIBgj
	HFpr5RxE8awXAomu4BCUhaUshCdeMnrMVoZjlzpeA2P8cpVzdjgvGEepJsMUEILjGIN+H0cZQfH
	lfOWdnPwGGatNGTWjdc2ifL9+Fzn9ssX7etPQk0Rg0QBtsAAlqcyh/mdDFSDtdVzSR5dC5cNrHd
	DGj4f8tJQd+iP6dgz39O9gcN3dK2z9KIuGyJQwgw1YmMZ4FI4+MZFH/kAuTe1WOKhZCUptvB8io
	09bTU9uGxorjJJ3Wg0+aO
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr530177785e9.1.1798825647467;
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH 00/10] media: meson: vdec: vp9: fix hidden frames, stalls and lost pictures
Date: Fri,  1 Jan 2027 18:46:49 +0100
Message-ID: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Hi,

This series fixes VP9 decoding on an X96 Mini (Amlogic S905W, GXL). Streams
with hidden frames are decoded wrong, freeze the player, or stall the decoder.
Patches 1 and 3 are not only for VP9: patch 1 avoids a freeze of the whole
board, patch 3 a stall at the start of a video.

It applies on top of two patches that are already on the list:
- "vp9: fix NULL dereference of prev_frame"
  https://lore.kernel.org/linux-media/20261231162520.4873-1-sancelot88@gmail.com/
- Doruk Tan Ozturk's "fix use-after-free of in-use frames in
  codec_vp9_rm_noshow_frame()" v2. Patch 4 fixes the stall I reported with it.
  https://lore.kernel.org/linux-media/20260627063905.79363-1-doruk@0sec.ai/

Patch 10 works around the firmware, and also answers my mail of January 1st:
the lost pictures came right after show_existing_frame packets. I do not know
why the firmware misses the header that follows them.

Tests: I built the meson-vdec driver of f69035c81d74 with this series and the
two patches above for a 6.12.122 kernel, and ran it on the box. It was only
compiled, not run, on a mainline kernel. Decoded with ffmpeg and
*_v4l2m2m, every picture compared with the software decoder:

- VP9 720p, 600 pictures, 279 show_existing_frame: 14 runs of 14 bit-exact;
- VP9 1080p, VP9 with hidden frames, VP9 cut so that it starts without a key
  frame, H.264 1080p: bit-exact;
- H.264 then VP9: 12 times without a freeze. Without patch 1, the board froze
  both times that VP9 came right after H.264.

Without patch 10, the same fixes in my 6.12 driver, which has other local
patches, gave 5 wrong runs of 6 on the first clip.

Not tested: resolution changes inside a stream, 10-bit, other SoCs, and this
exact series in a player.

Known limits:
- a frame that was already output is not shown a second time: a clip made of
  repeated frames gives 200 pictures of 208;
- a show_existing_frame inside a larger packet still goes to the firmware;
- at the end of the stream, a pause of more than 50 ms while the decoder waits
  for a CAPTURE buffer is taken for the end.

The analysis, the patches and this text were made with an AI assistant
(Claude Code).

Stéphane

Stéphane ANCELOT (10):
  media: meson: vdec: do not clear the isolation of the HEVC core
  media: meson: vdec: vp9: do not deadlock when the buffers already fit
  media: meson: vdec: resume if the CAPTURE buffers already fit
  media: meson: vdec: vp9: give back every unused hidden frame
  media: meson: vdec: vp9: handle show_existing_frame
  media: meson: vdec: vp9: do not loop over the buffers in use
  media: meson: vdec: vp9: wait for a CAPTURE buffer
  media: meson: vdec: vp9: wait for a key frame
  media: meson: vdec: vp9: decode the last picture completely
  media: meson: vdec: vp9: show existing frames without the firmware

 drivers/staging/media/meson/vdec/codec_vp9.c  | 226 ++++++++++++++----
 drivers/staging/media/meson/vdec/esparser.c   |  40 +++-
 drivers/staging/media/meson/vdec/vdec.c       |  29 ++-
 drivers/staging/media/meson/vdec/vdec.h       |  10 +-
 drivers/staging/media/meson/vdec/vdec_1.c     |   7 +-
 .../staging/media/meson/vdec/vdec_helpers.c   |  41 +++-
 .../staging/media/meson/vdec/vdec_helpers.h   |  19 +-
 7 files changed, 307 insertions(+), 65 deletions(-)


base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
prerequisite-patch-id: 5a1177092667d9457e7941dba453af207a6d02e2
prerequisite-patch-id: f2293d2fe360dda8f22634971878b8f457579eea
-- 
2.43.0

