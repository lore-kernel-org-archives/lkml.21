Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775764;
	b=IBayp4jB4JCQo3dkzUkyOGObsAQ0AL295sH+B22NtcOjSrXvTRmz/8YdFppyIlXxgqXg
	 z2QD2uUBi4RK8iLD4F+pwvmDzkL06fAADIDky24JjytfK4tpGrmCB4Q3O0RMLC6RwOsRa
	 tglSWmO+Ry7EEnZ5w01eGuRb5aihyz56pUVFHY5z6OYfgXfBHpHEoykiR/esmys4krGXr
	 211YnHa22a5fKnizQ999DUG5lZxuxZl9yAp1oR1qRHnUyzSa94SccKtLKG1k0AHdrE241
	 k7fivNG+40T2jkOhgJJcUSbZTL+kiuJdpuGQ63A6rmIV/7DYIrdXXfAbvaedOn6BboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
	b=leYcGTB39eGxisbxtqTQejnxOiPd/miFCgJHbwjx7w6LGSzvuIoXbbjex+PPEDL2QaA2
	 0vhkbwP5PkuSZ66XSfIdQS9lwz1+Lt9t1r0RfESXdc9qACopOrP9CBY6cFvJtpvYYsuXJ
	 XcNA+B5t9AIjl/1JRsJSXU/MbG2KPQl/YvBMimFHQZlW44jFhJh1sK11HG9c7zIYqo15Z
	 t+LnknKRf8fyOlVOzaNpvxQZaTx28bMpjZ3cWQ+WL70idBqGjV/OYSnWFdlsd2ikTdi6m
	 n407xN1r8iM+FR+jDnIrUHbHPT6+/5d+DdcFOtTSmbz8AaocyvpDzPqM7KLb+0rZzHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN4zrZth;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E463A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E463A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN4zrZth
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so3186627a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798775763; x=1799380563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
        b=FN4zrZtho/qH6iAcp9G9Kloxls8/B5QrRhGrUc1l7gwGe4tB6bE/fMbn0KXA99eclC
         C7doEFenhyh0DPhkw86yD4y/Z+CmO470+C1DKJYlRVYtHa4r7OD9wjMGy0SWcXRCX5qG
         Y+vh+pgIMnhtE6VRf2+7sfxuNKdB+azYYeYW+SEHOwd4I8EwDSo9o15gQqXJreaA0GOd
         ZFWAZZUEkNmYlpLO1xSwIgU4seJiNy8NYSJwUgwzt4PoUDzNMMFDKs+WN5/bVccXKu9C
         J4qP/r/+6e0uLk9yhODlVtGApNVAB+N6SqbVHgzIeoi/M2vRlK6a4RDn5nptiZ0EX+iS
         tbQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775763; x=1799380563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M0XxVXGIrfI3tYnBwCoyFAVH/GkaMeY0a0PAZ/Yzg8=;
        b=PFkum9MicNiCAQ8gUbeoj2nWUWWXKlOAGNL2MwU5btGPZDD78fDOpof6SJG1LEZ3aX
         bS8IRyNB5+vDaFStqVpEhOGPJsCJwuhfdxG4i54jdetBADhLR2z5EOqSIO8OA31nxZAE
         SJ4BjaNBhn7R5EBBxLmv+nYhmrS4QRcegXhbppVb095gmk2aHOQ6NYQIYqq47FjWx5bC
         2H9niCfDIPOfVb7rrgkp2Wu2zwdeTcET4FFO5/OW6uiJtYbcaPRZve8lQ6VpmzWUFyzj
         9wq8DPH7E8fQvYB1DnTA0mF83BD6a9U44pLMkqBqvAEeQNE02WkEFIZ+n24E+jhksNXJ
         Tqwg==
X-Forwarded-Encrypted: i=1; AL+hErF5f81MYF/P3JLaZlxs+yD41s3IeeuNwnxvduRwSKh08e5HjtcXEgfoKhsZo4NEPMvW4o2ASemATkv+X6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3eVeBv4tzqJmwWpRqrV+RhQuA0hUxouv5XcS1Xd/IkrO+l84Y
	TKh8xWafM/EtAJaaoi7bkJJsR4f8iCkXkXP6fMBTGImJ5kABsD2y/B6b
X-Gm-Gg: AZFdTZf5GWZc3sET9LEyjUKSscpxN5DOi8Id3VPd/D8KqXwxMFgz7g8VcKvry+IR36r
	clWM8rWHuS6QIUq1ZwYQtZVct05eYLAfMILdoLTW4dO6B6ulfSydF7A7NPGNFsJqiuqPMku5faR
	C0nAfw5syzIzV6hghE0jVn7P8uNS7J/zFEY6xi+MDewIvmcTZCMW6vSnmSxrgzbaQKGGyZCyE1Q
	bi7kK0RxaU2ZoAn8lYWG2ehPwh3/oK0I3TM43GiTe2JO4N1yG6vNFHPfe546X/W6JpQxMEiBttT
	Bzsu/lboTdNmGmu96OzIzhPYWs/7mYqRyTeNRyEVsOTrdo01AWu+slOiW81qtAidC/W9LpY8pNF
	pMR1MCX9alva9nMgzp5b4kIzGj7TIpX+LYnBdZUwxZQrbqCPJljv6IlWpx6BNbSpccPvIKobfQw
	6geMkZ7La+XgmDPpESZ5GozPBkH1GR4ye2kcMNhKkSTi2wooMW/l5yUJpMw0EMP4zVufT4mJ8A1
	pzrrZjnoX5lY9meuEaehF4uuqOi3cFU9h3RDB/3x02xyJcF/9Wie3PccAlKLrLn7MuLBPVxYcI7
	eWndm4p8eV98xmCYmaoFUf9naR0eXgGlbWu9079auJBDdpu1cGbxSmId59/t5Q4jA8tVxIauTsZ
	rTbRS6i74fGDTDuY/PMPMSLDFQFa2DRjQrCuqBon6gFVt/G2JnZoUIYjXjR8LKkk=
X-Received: by 2002:a05:6a20:2588:b0:41d:4e19:4575 with SMTP id adf61e73a8af0-430ddc0c863mr27494535637.38.1798775763009;
        Thu, 31 Dec 2026 19:56:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8-d504-77eb-9968-ab9.ip6.aussiebb.net. [2403:580b:35b2:8:d504:77eb:9968:ab9])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4d735c5bcsm951355a12.29.2026.12.31.19.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:56:02 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Kevin Lu <kevin-lu@ti.com>,
	Baojun Xu <baojun.xu@ti.com>,
	Sen Wang <sen@ti.com>,
	Shan Rizvi <shan@rizvi.nu>,
	Michael Coppola <m18coppola@gmail.com>
Cc: Niranjan H Y <niranjan.hy@ti.com>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	jml <jml@carbonforge.ai>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ASoC: tas2783-sdw: use the EFI data of HP laptops
Date: Fri,  1 Jan 2027 13:55:30 +1000
Message-ID: <20270101035532.82702-1-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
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

HP laptops keep the factory calibration and the speaker ID for their
TAS2783 amps in EFI variables that the driver does not look for. Patch 1
finds the calibration. Patch 2 reads the speaker ID, which selects the
firmware file, as Michael and Shan proposed in [1].

Tested on an HP OmniBook X Flip 14-kc0xxx (board 8EA1, two amps on link
0) with 7.4, commit 9d28c97118d8 ("ASoC: tas2783-sdw: use the BIOS
speaker ID in the firmware name") and both patches. Both amps load
8EA1-1-0-0x*.bin and take the calibration. Left and right sound balanced
now. Before, I had local symlinks from the names the driver asks for to
the 8EA1-0-0-0x*.bin files, and no calibration, and the right speaker
sounded dull. That is by ear, and I did not test each patch alone.

Shan, Michael, a test on your 8EA2 and 8EA4 would help a lot. One 8EA2
owner linked the files for ID 1 by hand on 7.3, and the bus of the amps
stopped responding [2]. I do not see that on the 8EA1.

One question for TI: is the digit in HPSpeakerID the SPKID of the
firmware names? It fits on this laptop (see patch 2), but I found no
document that says so, and others have asked too [2][3].

cs_amp_get_vendor_spkid() reads the same variable. I did not use it,
because this driver would then need the Cirrus library. I can change that
if you prefer.

jml sent a patch for the calibration of the same laptop in August [4],
which was not applied. Patch 1 does the same with one table of names and
GUIDs.

Claude Code found the EFI variables, wrote both patches and their
changelogs, and compared the calibration data with the firmware files. I
read the patches, ran the kernels and did the listening.

[1] https://lore.kernel.org/r/179591783778.39.11436211495652753233@rizvi.nu
[2] https://bugzilla.kernel.org/show_bug.cgi?id=222079
[3] https://github.com/thesofproject/linux/issues/5957
[4] https://lore.kernel.org/r/20260824034153.50193-3-jml@carbonforge.ai

Kel Modderman (2):
  ASoC: tas2783-sdw: find the calibration data of HP laptops
  ASoC: tas2783-sdw: read the speaker ID of HP laptops

 sound/soc/codecs/tas2783-sdw.c | 41 +++++++++++++++++++++++++---------
 1 file changed, 31 insertions(+), 10 deletions(-)


base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
-- 
2.55.0

