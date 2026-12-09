Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791268;
	b=EwaYIUPEFG0am6AoNySrOnfTWd9IbMxyZ1Pm8wIM2s8OShHOrlV/7zt6ePhoq5bAtpaU
	 cWueKz1GKvX2CqruXDsyViSV1PgMbAsIcPMgjdprndjtd3+AEUqDJTIN+t+LeN47mWOJq
	 umXQWObqZH6Ai2VXeqkBTPE2AGuFmSMTA99J5MDU8ZcYJmKKM+4Hq38zHiG88apoC9Vd9
	 T0J2rNIkVHF3Zsr1DnXakJrvUbWhGELvuYTWOf/jsedeM7Ijs0T6jTkfbzWQUUldd4vQm
	 iSJ9CYKje2mNxwbi7ih1M1IJPrwY3lmpu+Zz1AF9CtYSzyBio6vqMp9o51BH/g+ZMwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SWpj95dZPHhPvS4Wzl9KPf+KsScatzGKQhjcYdd5zMM=;
	b=x5N9sFJqz/XtLwNCxHAtSx3a48OikDEmEs14j0cbBr7X0OxnnLHbzQrwxtu/87OBNSnz
	 WPAWry1KxleJuhvoD4iVyv2mXAGdG+76An3qItPNVrp5PBJeqYw9JvORtA+fmRFHN0xuk
	 JeUd7FnKNQZSFXFvu1DJPdxBgvjZJDsB392FDNVW5M9TBbUe6rqLG7t6aLUzZBBeIAgHm
	 SsgjMEMMD2Zi785mRyRGvUABIVkn0lMPAGL55QVVYKVO2jV0YNxQ5bt+T0d2eaLnGrzeM
	 p8pQVdYZa1ybjaNrF0+EI4KiIUwhjMtjYhYisbUtvR3jrIA2dSuFM6Uu3xzUuPSnU2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmzSucuM;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B557606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B557606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmzSucuM
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-70b875f6f13so447333eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 20:41:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791267; x=1797396067; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SWpj95dZPHhPvS4Wzl9KPf+KsScatzGKQhjcYdd5zMM=;
        b=EmzSucuMyAFdNkNqPt7KLfpkMkJF3C2G8synf221rK67gEUy0Wbjp3kB0f6IA51skg
         mExJJArJ+jbrEjky2IwDlZif5jcY7b3sXOW/qo6dwWkdpVyUSoBp8FzWBcfOKnhaTCxL
         3GxTNDgZOmH5sshNqFrdQNHcMI6XO3D/Z6U6sVITjKNCLWjDBJn0rcvrfuBYxsgX8CqX
         V9PQkoywgSLyJPe0vT+kdqb7yTc0GsihoKT3vjSgeyEb8LBbN2rJ/olQpsc8oBb17Kb7
         LPowY5rl6vIiQCac25c2gOza2DsbMrbfX5zc/MG3jI3Ief5SRBQWBDPlZocwB/bC0uL4
         vR+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791267; x=1797396067;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SWpj95dZPHhPvS4Wzl9KPf+KsScatzGKQhjcYdd5zMM=;
        b=czKETlA6OSJ1tbzGn3Kh6kyy7TwzGHyRrmdTgHVBD9vDpx+tbPTCBqlYCCy229SIRt
         vQFdxz17Ls2xWkD8kSceCSVOWjBre+BOoEILPodf5KVVoTZ7uXRH13db5otkoVeRIN7U
         AEkrsHGe3FLs+nvQ6GjFu5t+KoiMURo6DK9m3jXp8HWUz+68NjP4qLjvGDR5fNjlUk5h
         zM65sYFTwBdkIQWEzYVTA0dkAyctANTHS/cMRSY+Obc/sNhKyX4pc5YwGUac2KPZc4iz
         LRHK8VAbmxwXxGDY87Q8z008mDmnGaVNGtwUFfvJdRgm2lueWpxlymL5Mna9umAYEV0B
         PMEQ==
X-Forwarded-Encrypted: i=1; AL+hErGXB6Q6RjgVSPwNECiPyELvcKTyGob9P4Z4WvLvSmGmeV94L49+TNx8cR84HbHG0V8rwpyZ4kjX7T8jJek=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DU3tkb6tPZIda7MtOQZlcvquukPLip66fp15Np6P/MrxudFcV
	raxiZrFM2qkmuvw1MIphnZsD6p+jIiBanGZVrzgtRyKyh7W4/LtJ1sXW
X-Gm-Gg: AZFdTZd+9wpw/fnf5PF0VfCkpSRQBvTYyIq82+gQC/zDx3AERFHP4VuXxxLlV+Qguq7
	O3LszAHttsYbIr3LTwBCGE7mXq04MGtjpWPZXJ4SEymPT5TG4LEWQaJUabSRAqtII4aZtu6MH+j
	DIZSuc1/xI6hNZjrc/AA896UWcVnJAw/Pziri/fRbWVVQbPHqswHDS4T9M86v0zht13IJ/Q3ZFR
	N4Xu2X4gvLhHNUPR4n0AE5n+zBP4/qI297sUeXKRRa3RUkMRWBff3frXsc/4jKjFnxrJ0i9J7Nz
	wyMgJ2m8YP224xjh67oA6gYvxjRQT7pwJ9iFV+55y8pXIpa6jTAfapyh2vXpXcQ0uxv6l+LKqi1
	Vk1Yx/ut0cH42Pqd586h0pUIc3J3AeVBtFNar2iJEvFWqerBhpAyI69X/rUMiZ1z9T81pWZN00l
	iYwY37czuKHZgUCdJq1Tu5AifrSt0wCwbvwRwD5kEDA/YARCkM7fXwzb8E1AsxFhUNO/iFv4M56
	GyY82XAEgvjfE1WoUN/frzkbP2QsejvBJLpW1RXnnhKD7t2QDP6bwlD06BsBUGRLVfQQzvm7z/U
	InmDT/ZiqB/qzYt+hEESnZDrZOjbUwalOUp/Do11WyAPvLUGjG5MiDjxvY9UQJtlT9UE3288aNT
	ZmwYY5g5M3PjRHaAjtaZyzXzzXvpw3R2lAVjxHYa7GTQr5YDqvLlGR30xm5KuZaMmwmBx6Z153w
	Jsk6EgWQzb4ZXut2ZsRUt1C6/JhERRRmXIsvlSdxsj3pkTrdz3/+T2oeA=
X-Received: by 2002:a05:6820:a65e:20b0:71b:3f10:c4ce with SMTP id 006d021491bc7-71c29a1cdb1mr819978eaf.41.1796791267294;
        Tue, 08 Dec 2026 20:41:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/3] mtd: serialize dynamic partition registration with
 removal
Date: Tue, 08 Dec 2026 21:40:58 -0700
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XOyW7EIAwG4FcZcS4tJktDT32PqgcWZ+JqsgiYq
 NUo716TuUQ9TSWQ+A3+8E0kjIRJvJ1uIuJKieaJQ/10En6w0xklBc5CK90CqE6mqxspyzEHudi
 YKXODXK7uQt7u5xVk3Wrj0NThFVvB0hKxp+/9l4/Pe2bmC30udHnhbELpop38UEqsv5R97+L7g
 VKe488+5grF+d9EvEB61/daOagawPfzaOny7OdRlIlWfTC1eszUbHbKdD6gAtPCX7M6muYxs2L
 ThqBCaJre+e5obtv2C5xyFTGwAQAA
X-Change-ID: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A BLKPG partition update that runs while the flash driver is being
removed can leave a new partition registered after the driver frees the
master, or removal can free the partition while the ioctl is still
adding its sysfs files. Patch 1 accepts BLKPG updates only after
mtd_device_parse_register() has succeeded and until
mtd_device_unregister() starts. It does not depend on the other two
patches.

Virtual concat devices are registered without going through
mtd_device_parse_register(), so their partition list and locks are never
initialized, and every ioctl on them locks an uninitialized chrdev_lock.
Patch 2 moves that initialization into mtd_init_master() without
functional change, and patch 3 calls it for virtual concat devices.

Patch 3 conflicts with Yuqiang Sun's pending rework of
mtd_virt_concat_create_join() [1]. On top of that rework, the
mtd_init_master() call goes right before add_mtd_device(mtd).

[1] https://lore.kernel.org/r/20261103143953.69642-1-izaiahsun@gmail.com

---
Changes in v4:
- Split into three patches, with the BLKPG fix first
- Check the gate in the BLKPG ioctl, which already holds chrdev_lock,
  rather than in locked variants of mtd_add_partition() and
  mtd_del_partition()
- Keep add_mtd_device() and del_mtd_device() as they are. Initialize
  virtual concat devices with the new mtd_init_master() instead, and
  keep BLKPG disabled on them
- Leave plat-ram registration unchanged
- Shorten the commit message of the BLKPG fix
- Link to v3: https://patch.msgid.link/20261129-submit-mtd-partition-publication-v1-v3-1-add0dd55fbc8@gmail.com

Changes in v3:
- Use chrdev_lock to serialize BLKPG and direct partition updates with
  unregister. Keep the existing partition-list lock scopes.
- Open dynamic updates only after registration succeeds, including on
  masters exposed before parsing. Preserve the locks on a second call.
- Handle the virtual concat master's direct registration and teardown
  through the shared MTD publication paths.
- Link to v2: https://patch.msgid.link/20261120-submit-mtd-partition-publication-v1-v2-1-8098cde01961@gmail.com

Changes in v2:
- Use mutex guards to keep publication and teardown lock scopes explicit.
- Link to v1: https://patch.msgid.link/20261108-submit-mtd-partition-publication-v1-v1-1-cbff20b1351e@gmail.com

---
James Hilliard (3):
      mtd: serialize dynamic partition registration with removal
      mtd: core: initialize master partition state in a helper
      mtd: virt_concat: initialize the master state of the concatenated device

 drivers/mtd/mtd_virt_concat.c |  1 +
 drivers/mtd/mtdchar.c         |  5 +++++
 drivers/mtd/mtdcore.c         | 20 ++++++++++++++++++++
 drivers/mtd/mtdcore.h         |  1 +
 include/linux/mtd/mtd.h       |  4 ++++
 5 files changed, 31 insertions(+)
---
base-commit: 14b6830335eb6d70dec7a235094d66c22d38eb07
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/fixes
change-id: 20261108-submit-mtd-partition-publication-v1-4629be94d7e6

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

