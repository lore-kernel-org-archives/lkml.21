Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673106;
	b=Qhlg0N+lM8iI1wY67McwGGMLPA2ZX9MvVe+YxTmOKzmt7/a6NUw1baVvQbPhZ/OKDXaR
	 rsTgIa5u9OsP9QtbGu3ZuNVSiOQJ1cyS2QUVcyZAkKt3a6/J33978eCKpEBXBl5cYFMig
	 I8gBmTbYIF1g6m/yCOWJDv7d2rPwQKtuCS3r1nOS9ze8ZXirtokNuMktU4buOS0G4BT25
	 iyrzynnKBXwDtgALypahBZJNYEiMC0tUCyQSpoTPi9/D9rLjYmOEQbGmy6TjYCfOw+FWO
	 l6mSp8itOQdaCe8/1FZLsihI7sczNxeFMaNlAR6KsOgsYg/yYqpVNGFDudBjOW0nWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
	b=HYxXrlYYOA81Fa0tUJQ9BgpdFzHxiDSRVHvSZsAIZbz6hwRVvspQ10LgwpCNUEZMEUg+
	 Ihy3T7nHnSZlJ7p3zG7htXxh2h4TPpX1XbHGOw0krfJQdnAIpQ2SokHfBiwKs41TV1QWL
	 lm6vgV00GSuQezVUJD14eUm2zS6ZLyafn16IzzCeTpt57hOjduTNZhJoU+8gTzp4IQ9fr
	 JZR35t3gLUL5q4RzNBOOFpjKM7BsDrfQ45M4SXZS4+bvbdeYkUmRWiWbDLloF/Ew6PfpX
	 G9QFnKphPnvqO/z446wJLEn46f2JbFADuw5YeeYEOEBM20b45Jba+vY2eircSh6ZEPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bf9u/PKF";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07151606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07151606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bf9u/PKF
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so59938f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673104; x=1797277904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
        b=bf9u/PKFPjaQW5pHwUcCTMr5wPtvvIeQi4oROpD/PXoftl/1B00smajohruYarZjJO
         9xR3tj4vLkJ8az1XBdKw7/U5yhX01Nq4LkWEE/cC6dfemBn2ezCkruRvBcj3K8YR16Og
         urNXey31+J+aFnjN5KgK0gntG46Rjd1ZbEb3dG1YRiVsiba63i6DCiuyKzI0N0sZaxlM
         LloO1krOFDy8vqm3Fyam72e6A6LGt631UHqjjixQ613IR2xsnlgBbh6XElP4jXdsZonR
         FuoSk/kN/lFDneYhNdBChERXYA72L0jZi5lCECZSpVia8miSq6GpwijCwvL9ldHEKyfB
         XN4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673104; x=1797277904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkAFYE7o6IZRoNI9RDVd0gM3y39u9qo0q8eJaCmxvAI=;
        b=VGPWO1R2R1YrbSb267AMhRY9pHTjFH3GZJf9qGnPWZuqmgrCIjaqaTzb37Cg0H9hL8
         8h4P9qCmPzgxCw0FG9I9cYrttFvAorcZ2rLz3iuHS2d5ibMl7Eunl54xW0MCmNPk06go
         1gSj9LV/8fflUUuKnuxHK1QwdCof5w4iAtwibUoLgcu6Lbzsup/NuNpFSk07hoalYHQN
         AoEZCWMNY3ZMliZ6CR7Gz05Lg1z4/Rww6xhWsbTCNS71ch36WHoZTNshJmPf91UuJkLr
         eFbFXUXgU5fBjG4vkC4nMjWhAal4tl8id5YVEc6rusoCVpUFVm9uqOuHGrjVKrCE6sNx
         SVxg==
X-Forwarded-Encrypted: i=1; AL+hErFONSM5KTGcjgNEqqesmngzs5HGl6swm/Jn+xYRwb4dlrXz63rBEmReH2TL3UKHwB2kUVdpV5qh1blEH8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHypsoYlHO/PoVr4EYDceFWR2lsvPEA2lTMUk3R5b/y+8vzVC3D
	7bDtrzcvj1jfK1Gd3fLCfzikboL9mJkoT/woIaUK5+bSU0QBy33KBDWe
X-Gm-Gg: AZFdTZeMryZUmWTJVbyOKo2613GI/5cIpxgXCqampH0+vxKl79u9qtwBNTpcyf/sOcf
	by0Suj/VtFRuDkI4/x/Lc6PTVKOx/5CbmvswK5DEWPFsfi48tmYqjOyoo9pYfNPhuC5F6CEM2KP
	EVSbPsBgtKQuCdyXh1oqMBYys7+RzlrJMte0mhASWoNM0UGTHVsm1y4XoRk0UtKr+o4pH1efCsS
	Gk2vesbNo0ZkKOTrrm56l8/hgLyTbudy7l2EhH00IUoIHIVrEfn+YmLKYCWVlQgLT1O3A3y08C2
	n1MshpvtIJBM9CoW/AqB7t1Z5g/FyrScl4bX9Sob68+xNqTpNhkXOeAybtZ4iSLWC3wkzJyX6El
	LUqgRJf+DR2yCSi+EwAi73Xl3dx48g/T5pVaSFlzBbekd7If5UzHF2Mal42H/AZmHBw+vOPfiau
	agdsY7N4PfWBYgLxFTA6lVEuDDUIBwxuibYG63iEYAhV3OT+Ct3yaR8/MdXzGEycNOldpSzkNTr
	wH5v0AfdjUTIoZ6wdvVgoI99fIOAEjHnSK2nH2Hs/OGif6dv/jnIQdI3+adFXjKAm35J1Oi0Wv6
	c8VptsqCcHVQDybejvyqDmI0tDO4CaUCI3l8O2VzIlxvNzp8wJe6YgOmKFQM0eq0hDhCz0Lh65x
	oH/lqnTqwwL4PQlE7uJsI1FTk5A7Z0KSYgL2sw9E00/8ansjhyTZPnLHdvuqZ5YioRf+Fe+TMjB
	sk58KL5b4qFS2CLB4plhkdYX2t5y4AWw9IByqodPNBACCZAx2wNE4JlBWlff6z9M+yaGFmN8JrH
	ba6dnkD0kjS7CWrCuePzbMXJk7PXwyFCUG/vUuq
X-Received: by 2002:a5d:5f51:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4d1e23603f7mr21220884f8f.1.1796673104214;
        Mon, 07 Dec 2026 11:51:44 -0800 (PST)
Received: from px13.tail3a7e86.ts.net (91-201-161-69.ip4.as24916.net. [91.201.161.69])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm26001704f8f.24.2026.12.07.11.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:51:43 -0800 (PST)
From: Lee Mann <leepaulmann@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	linux-sound@vger.kernel.org
Cc: Baojun Xu <baojun.xu@ti.com>,
	Shenghao Ding <shenghao-ding@ti.com>,
	Niranjan H Y <niranjan.hy@ti.com>,
	Waldemar Hamm <waldemarhamm@gmail.com>,
	Antoine Monnet <antoine@montane.tech>,
	Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	Matthew Schwartz <matthew.schwartz@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: tas2783-sdw: only split the stereo stream when the amps share a link
Date: Mon,  7 Dec 2026 19:51:32 +0000
Message-ID: <20261207195132.12285-1-leepaulmann@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Commit 5310547c148b ("ASoC: tas2783-sdw: restore the stereo split when
no SDCA function data") gives each of two amps a single channel and
relies on sdw_compute_slave_ports() placing them in consecutive slots
on the link.

If each amp sits on its own SoundWire link and the links are grouped in
one DAI link, slot placement runs per link and each amp is the only
peripheral there, so both amps take the first slot: both play the left
channel and the right channel is lost.

Only split when the DAI link has a single CPU DAI. The SoundWire
machine drivers create one CPU DAI per link in a group, so this means
both amps are on the same link. Otherwise keep the full mask, as
before the split.

Tested on the ASUS ProArt PX13 (two TAS2783 on SoundWire link 1) with
the v7.4 driver backported to v7.3.7, speaker-test -c2 -t wav: left
and right correct. Not tested on a board with one amp per link.

Fixes: 5310547c148b ("ASoC: tas2783-sdw: restore the stereo split when no SDCA function data")
Suggested-by: Mark Brown <broonie@kernel.org>
Link: https://lore.kernel.org/all/179665692717.222727.18245024100632105389.b4-review@b4/
Assisted-by: LLM
Signed-off-by: Lee Mann <leepaulmann@gmail.com>
---
Follow-up to Mark's comment on v3, against broonie/sound for-7.4.

AI note: written with Claude Code; I reviewed, built and tested it.

 sound/soc/codecs/tas2783-sdw.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sound/soc/codecs/tas2783-sdw.c b/sound/soc/codecs/tas2783-sdw.c
index cc9a3e1..0dcc0e6 100644
--- a/sound/soc/codecs/tas2783-sdw.c
+++ b/sound/soc/codecs/tas2783-sdw.c
@@ -999,17 +999,19 @@ static s32 tas_sdw_hw_params(struct snd_pcm_substream *substream,
 	 * Without the SDCA SmartAmp function data from ACPI DisCo, the per-amp
 	 * init table is never written and both amps keep the PPU21 Posture
 	 * Number from tas2783_init_seq, so with the full mask from
-	 * snd_sdw_params_to_config() the pair does not render stereo.  On a
-	 * link with one amp per channel, give each amp a single channel, as
-	 * the prefix-based split did before; sdw_compute_slave_ports() then
-	 * places the amps in consecutive slots in link order.  Links with more
-	 * amps than channels keep the full mask, as do platforms where the
-	 * init table is applied.
+	 * snd_sdw_params_to_config() the pair does not render stereo.  When
+	 * both amps share one link, one per channel, give each a single
+	 * channel, as the prefix-based split did before;
+	 * sdw_compute_slave_ports() then places the amps in consecutive slots
+	 * in codec order in the DAI link.  Links with more amps than channels,
+	 * amps on separate links and platforms where the init table is
+	 * applied keep the full mask.
 	 */
 	if (!tas_dev->sa_func_data &&
 	    substream->stream == SNDRV_PCM_STREAM_PLAYBACK &&
 	    params_channels(params) == 2 &&
 	    snd_soc_substream_to_rtd(substream)->dai_link->num_codecs == 2 &&
+	    snd_soc_substream_to_rtd(substream)->dai_link->num_cpus == 1 &&
 	    component->name_prefix) {
 		const char *idx_str = strrchr(component->name_prefix, '-');
 		unsigned long idx;
-- 
2.56.1

