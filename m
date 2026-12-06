Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575633;
	b=NzFqkDvZjnE6r4RDrMtV2xCo9iSxDVMYaI/U49tAKqB66Tzo6P3aBjHNs2RB0uZvxFAh
	 0v9AAQPTKlvhIFBBlqM6xwbJ8htq79f2k5oePMXIJZNZvrvBvLVZr9VdQAkbsjItNmDRZ
	 mSubmWqsXWIBWBxaDP5OIusEOCQjAWolHL4lJXpJN4XXthDtVUbEit/rdYlpGL2IwQM6y
	 h7Zjn/CWdFfwC7akKrcuaCAEpVn8UUu5A/n/H8yHWyXzx9tUohdaZK6Gv4LW0110BjFOs
	 mpE5/Q7TmA/LbTyvzSJFlGUn9jYf7opR0/yX6upEOpkmfgS2ZSApp3+G9G+p1uhwLVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
	b=Oy8MvLteC6yqC9/zO4P4nRws2LEY35AodQYcq5xT5vq83qnE/VwhBUH5d6zvDKMJPZC/
	 uZHZvTMb0O25q1wDahaURJ6kj+2KQWb6+qw5GbGVM+rPOZvCI4d8zVLSJ7VEzr6TmRcOZ
	 TjdA/PBcavk5XcbRJnT/HeOJUYZWM+gjDAUm0UIBixEagwPM6y1wOQWV5ttGUfNJQSUgA
	 Z28+JmRZCrEN7KbaZNeEkRPwFkYQqsv1cUjYJWFvnVdgmEeNUJYZirsDxJEnZ6ITaMXJs
	 t/brultigKb25q34HZMkEUibkU3hZglCpbuRbJyiBs2klcujGdtCe//VVbcp7GyqT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWVYqda2;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF203606A689
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF203606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWVYqda2
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8451a619da7so1693232a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575632; x=1797180432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
        b=NWVYqda2ZUJgLiwcM709Jp45Gcym9cIXJlkY/acIhstT1DxT+pi9Yw++rn3ed2yQBV
         AmtGpyRPTilN7KJC+M6nm55JD6sSV0QahdwVqG4LuovYFVdgxYCl6D7uQVKaCKonwEzy
         wnBwt2ENH7IbkSffRFuyKCIBn+2q3E0LSK5m8qGWlBbLSS4xhtaGa9NbKuyQzKemNgg+
         9Hy0SwHlvgfGU6eLDXRTLNoItjG76YsAkrHaOp1tSc13gu0GfFoV65exrMoTcvLsX8Qv
         nSSvJiDpr7/zxmRtYetBSVsqe8XLNsjbewbaLpkavFZWhhTUiZhSH8WYTNLN0bg7wtO0
         Wp1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575632; x=1797180432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBve/whylm5G1ciLxYKdv1ACfT3u5I3pSRzJCfXkG0w=;
        b=wWt7KiJjLYU5kZ8QaHE3e6DoK5RIAnciyRDUWllyzIcztroh2RnU6ODrNBg+WdMmU3
         xLk4lSeWv3IVOwbdRtogzcvw8Y37dtcOOpVAl1L3kIP5Tdbigo9tPOFtunlwz3kLtGvS
         abRJIls20exFreILVRugosPtMZHgyjI0dVRED5Vjv6NrC5IRSS6mDxnQSED3CFxGQWSp
         nl3xvTqfTejbL24/pHPeo/LvPRkro1rKu53C8rL8Dbq0mduCNZdkg1p89ThDsKjyboCY
         NtcoCKuNRQGXysQigOKIdNU8AWwdsipv0X/ntz6azKoRkOmPaWCjzPvBGWuQGGYn87Ch
         VICg==
X-Forwarded-Encrypted: i=1; AL+hErGbaaVW1T77XxaCioF3N7w76Uz0pWv2L6zFb22hjvBY3mcqY1vgVjRkdjxVJbF0aTPVoz59b0uS0N6RTsA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xk3W6Vks7ohLKGv4/EXYOZsoSr55sVegIMqmF4lTaOKCIygOT
	Bd9CVEuczkMZ8IDrV5Ctvno0hhB//cjH5yN8lxDHFib6BzISVQK1tFaV
X-Gm-Gg: AZFdTZfcsMLB5BOKQ9f+Rr2ElMB+K2oNb9LfNjvx/WKA+b19jLHFZ7jAfoKzavKCXZg
	zNHZYqR4Lwt3TYzZ3LkhKR+NR5Ua8LWJUYGpcRKK6SBwUos+m9a78iHrr4DHYRLezm8jcY6KOyP
	V2z6i16kPGJZdOjuFTBeI5quc7tvCXF0nUcnYKvTA7ohGI+s6P9wuxBTnRK2UShntOx39iqnyF+
	bTa5kFcZl9yf0y6GcVnMRjBIDy3Qy0VixMoo2ghWYw/QiEtkSDvX/gE5nmgySehfXuhDJtzpo7b
	xjPi7Yhz2/VveCpE4xYm8iiLO7SeJPgOHruOMZXT8cV4wAT3nLslFRJa2SJZYbmzQWcAF5iqnYL
	7In5BKVFRmEngKIy8gBPiwtkbFtMzdW7zjTtDhFY2zZODJVHHB8m5BgUHI+W5Dua47wsmSWUvnP
	nvQc+mrahRzlcC73uDsfv5XXMFw/WdMlH3cJ0XQsl3iC+fVqHj/aNX6SdVA57ndJEOBxpzSEJNw
	KESBL/oUp1ot6brLIc2BjDrqnK/B5NC0kmdjjLlT6DyUQdalsMAi1O3BALITXp7kZHq/3STMouG
	Fi2yEXDJFRAOBjvh2BlMZkelRpovRibF6S3SvGEkIF7waA==
X-Received: by 2002:a05:6830:2e04:b0:862:c089:d886 with SMTP id 46e09a7af769-863f884aa57mr9257071a34.0.1796575631954;
        Sun, 06 Dec 2026 08:47:11 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm7949782a34.11.2026.12.06.08.47.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:47:10 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v3 18/21] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Sun,  6 Dec 2026 10:46:02 -0600
Message-ID: <20261206164605.3509988-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164605.3509988-1-mrwillporter@gmail.com>
References: <20261206164605.3509988-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index 173bc218366f5..403c56acfcb89 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -668,7 +674,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

