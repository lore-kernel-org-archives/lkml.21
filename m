Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171041;
	b=0QZcRf5LcXd/fi2pnLFShqdoc33GZfIseWyW2IgZF0XfE6eonM5Wwaz3lZmgvwemDTX5
	 vHZI/WtMlzSrQnUp3cljG1dmoUwAl5piW/tRbotKsbfedxlJ0HReCQKtwefzlOYeP8jqN
	 W9vPqIPENUxkBsuzK9iAUXDY5TfDvS+ue3lb/vWTIQgIP9QJWrrmGhpYnoWb+hcW3R0T+
	 m2X+S/V0+XfD62KDV6NGAAxdYURAxhw504k0R1pmO/OQMx1iDknJ6NHTlTwDqRD/xiz4e
	 NqwVzgWEEAXNzrJj53sQO9I3mxu1sOfpzqgp2flks/IB3C7GCAOIS68Eblki+PBeZZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
	b=sXvQfePyPxWcIW0akuUza9myqNZ6cfYByPH1F+gB1BCZiDnGJp9KP72h+xItAO5k0qpv
	 hzP8GWPKDgUVx5LFw9sHidU9TdJDo01fPTN9QLzvjgy+U9WoeLkrZYVLr81DYIntVX/ks
	 rk0z0e98PfJLr3iN2Qia3CIas4DPp/RX00kBrravIcfgID4/WZIAaMN10ie4uELCGXUr2
	 JEjGE+3oRpoQ19AZ1YHcwnU24MtO5qIzlAD9faf7C7m8ZGh7oYSXaSIN/YTKQHeUucQi9
	 /5rRnIK2cnBJUCmlTm21S8+Xvjse+kbn1kKd7aeWKRNSXN7eeVKhb4bJqh5vs25ZpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEQDx8Ca;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D03606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D03606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEQDx8Ca
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-537548b811aso99188341cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171040; x=1796775840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=SEQDx8CausoI3MmVvvvoeU7RlhvAmKQNAWAt4EVp16GBDov40POG7hjlDyjtu+e1+3
         JVfdwHkyMn2Rtd++FGAs7EnpRWN5wXQpyUM2u2CTTWlSKdfol3v9GGDpBb5KlettuaBE
         BcrfIXpGLMuFoIO+EQr7IjX4YpmwZWWqbocHk9jf+ohXtUfeto1PYFcIwi60AyJF/fIx
         Sj9/uLriUiidry7DF2o+VxoAc+EuPnJBP1Ej9p8Ev50+2lE60U/7njyAI6gg8XTq280C
         yxEGay3JlhUkD10oXvR4PVDjAy0OmV3CSxNZ2ipcxoQOsT0JXkxeXEx7PMoEdJvrnpdr
         ihGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171040; x=1796775840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2sye4Pql35Aydf0RfvZAwtLADes6s6IBZ1feQNj6VdM=;
        b=Kq0klvYgi18iuzgdinLGfJ5ph3HmWTE32RpYp0WOIdKgWYzlB0iZ/qWCAiNurAgxwO
         zXcVhkuKIh+eG7fZGIfQuu1nkeeF5Gmx6GhI6vMQWd6pQmiIqQBKFS2kD7hf9IsWwYpb
         w9gm6S5aawYnnnJ8YpgSvHV1r8GqRK589v0nQxBG5loeHLQHTnLSr10+ErzprckTmNCq
         x3M69KEclNrRktD6Wg4hSFhKrRste9Y4722oSYSRH2A55jOtZi1WZZT/2VQg13r91hDM
         wJyrK9JmsLA/9c6PSpl1KGAOsBdKrGuom7jdGuWBmf95G45NyPasgnbVbHki+9RekJQy
         53fQ==
X-Forwarded-Encrypted: i=1; AL+hErE9sENF59wRdXGwiVCxyfdW/VEzQzE3spXUAZZAwYsW+TqLijA0AG929eKGjvtwD4niIG4sIfvN3ApqHpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0QBQo0HbKKj14FUoxWOD4bFS3RK2baEOcNNNbWxdmw24gV21m
	6tD6N8BBmnCxQvRMPoA7A6GExOLwW7KsST8GWBEkQGaBWEM6O/6rxMWa
X-Gm-Gg: AZFdTZf96C7llIVtGM2Fvr015iA/2evWvSDIDFK+R6kcGoc50zLRCklRoYUs12lh/CE
	5RagUFCWEA97v4IGqiXP2a2X6iI2anSDN6vnbfRj/SiOrAM24wRYQJV72pyhXsMl/zBQ+9IwOSl
	02UoHs4dxCydvHaRPw7cVcFfpYkV0KljvsVDW+GwJTPPbznNAh6q1dDvLOvTJ06y/DKJckpmLCt
	xsHD3/eJavEm4Q4el1TvNntyWZ3DHRqtbkXOFMSklx9cU32XAwWq8GPk7ifd5+ds0bMfcvZEtmi
	ssQpq8b6mrA6b8IGosm+eJwT2psT/v9THVBN7VKbokRA9vucBv5wx2DxezPjRJQk4Yua2K+fLxK
	o/EV3+aa0QduRZaNtp1eRvxQOTUs74YDrTtf8Pyj5+Tu/8v7+azYeFNDJpSvkitPP0HTu/73Usx
	LAkXX1by7ys+4GFvZEgH66Eqe5qs38virwgNgNDTCoC4j7k8HS5xbT7OvWZsAqnTQcCXQlnVukJ
	ffVMTmkPAnPSPXMcqLql2yiXmYiR2QXDUQL+uDaohtHgfK4IW0VehPf41Ta5i0kdWj4WMXrMu1o
	3fV+IsNakysf5jM11G/MTRoGcBhcs50ml84fWt7KXPR+axp/UIoEbxUZ1uH0+PHCAIclEgfGgzB
	BprqP1T62xnuMXByjd/58W5qNQIBeGQmoBPfg7g==
X-Received: by 2002:a05:622b:50:20b0:55d:32d1:2566 with SMTP id d75a77b69052e-55d7c1582e8mr500865051cf.22.1796171040020;
        Tue, 01 Dec 2026 16:24:00 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm327084731cf.2.2026.12.01.16.23.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:23:58 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: Andrew Price <anprice@redhat.com>,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] gfs2: Fix the inverted barrier mount option
Date: Tue,  1 Dec 2026 16:23:54 -0800
Message-Id: <20261202002354.72253-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

For an option that can be negated, result.boolean is true when the
option is given without "no".  So since the conversion to fs_context
"barrier" sets ar_nobarrier and "nobarrier" clears it.  A mount with
-o barrier sends no cache flushes to the disk, and -o nobarrier has no
effect:

  # mount -o barrier /dev/vda /mnt
  # grep /mnt /proc/mounts
  /dev/vda /mnt gfs2 rw,relatime,localflocks,nobarrier,rgrplvb 0 0

Use result.negated.

Fixes: 1f52aa08d12f ("gfs2: Convert gfs2 to fs_context")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU: with -o barrier the disk gets 0 flush requests for 20 fsync() calls before the patch and 80 with it; -o nobarrier and the two remounts are the reverse.
Found and written with the help of an AI coding assistant.

 fs/gfs2/ops_fstype.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..95ac305e99ab 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -1526,7 +1526,7 @@ static int gfs2_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		args->ar_errors = result.uint_32;
 		break;
 	case Opt_barrier:
-		args->ar_nobarrier = result.boolean;
+		args->ar_nobarrier = result.negated;
 		break;
 	case Opt_rgrplvb:
 		args->ar_rgrplvb = result.boolean;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

