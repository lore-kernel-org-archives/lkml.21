Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993542;
	b=dojr/s/TELBrsZVdzBa3hw+fFRb4VsLsOI76FgWImR3yVQYXVMsDA2z8S/Xp57KkZOLA
	 5ieLJbkHaTjoiN+9Xihgp/b2BX5Y3z05+sxVnmtrMDbmIZX/vQ6Agbk9g4S4HK5IbjKP4
	 dQ3kKTi+/Q1T7Qpobc81Lis4BveCFaxN6A8GMLxJ4LeoLw/hxVzehwO8dpTFMMlGkVHQh
	 cmJzuoBu57CrCf3nmN0A/Boj5fBhdlj1spf0Gb1bccp8ZJZET+OAFhPF6IPbOv4gNpZ03
	 JsnKUT+i66jNSCm6WE1yVTcA+SI5vBH3MmY0sUFVSzVDsyQZVmIcinCPGj7h6xqgtdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
	b=Rr/Ep81TZXm4VsDgJFB+hrY+tEQ4LVliU0TuoZ7fBklq3NcSFk78c27bJg4JaKvgYeTP
	 ypNBf84vZG60CZYtM68jC2rB6k3gYMeFDqGuiQ5/t+O8rUfaHf+wzojyZB3oG0AmNAxo/
	 mD7OoJYMn6u2E3Qc2BuMZGxtG1oEwuo52L7NrjOsVkiKvg1gW7a6nElVOoP2yjDRKtcYF
	 raexjSDIZkHDm7YxkWGfuosPAwZO1cFvynDpcQUXtMwHxvxE+z/aa//aVRBiROz8Nmp9w
	 mWJkTEu7DyDeuPTp1dQa+GjbT+evgU9fkhWJksT40c2BZ39ycdalyjj8uIa1K5/bEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY3hzBge;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EBD606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KY3hzBge
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38692f62b22so729917eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993541; x=1797598341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
        b=KY3hzBgenqF7P/IGR939U9h6lA+MkS4mIcSocp+A+cMuB5ve+Jx5A6Z8Mr0/mZilNZ
         43JhQBhdyFxdQak1ROaR3ivltKdyJXlgp+LuVxp6j9YqEd472Zl4yHhLsDbwTWQyupLD
         ZHm39SqKRcIVHYPukRepGJsk7rBSjHEctKBSSZdkIHi77hjmKdzn+NyAa3AH00S+iExv
         eq5pKfqX2R+hXTQyr+lscxqH0WAE9mtHQgtUMGB/kGQApj6qWWytp+zl/KY+t8nCPTF/
         /uBYC9sfR4mKD3OnWGZEUKmA32GWPErjQ/5pPULoa6ARyZkUJ1aeu4cHDySgcQ/FqbQa
         rB2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993541; x=1797598341;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yORcxPEeeo3GASqFmIGY/LW/CWCsDpOuNj6N2ZqI6g=;
        b=o1yN7e66VZR6uMZUo1Mpxs1XrdXXrwHjxxxY71wVdE5LGa21lXewpMdNy0ICNUmKXI
         nIWw5BNJ0soFJRQukZhCPlqlwIOhxZSTTMtPYZxeSvP/voxpP89fJQFScVOwYSsxY6jE
         om7ksQU12h6HEyqd3p9dCkqHHq2doZHtaPYYGmfkxnW89m2GaQFQMmfSq6gYko7l5kug
         2BpIwxsS1Xw+i3aAYnQwJsphgHr5JbbI+YKHEBH9S+QGekuwirEjhDZW5/hPjk2nMYT1
         9fsAhjm+jIRlBTEjrEaCXm8KIZ4Rq8HDBuUiUh+ybLCaB/2yv8EmguoCC8m6C+JOajAG
         5quw==
X-Forwarded-Encrypted: i=1; AL+hErE0H26fbRUGMynJYXIcczaOKfyC7AS0DfJNDVjSlL5HniqUaxztREuLYow0dQPQdqBL0YO6iDy1qp934Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjhg8Wup+nKaB6+f0dVR8sCl5niALHokSBGd+HsKzXTyJvRWjb
	jkd4Nsfwe7cjXz9mwOjkIPlsHkszzYm3LhCmNZHIhTbm0s0+hsWqRf3a47zi5L0/L+U=
X-Gm-Gg: AZFdTZc2OAzeqYZMGqGDr3Rz2ZaxtYO+pQvgBI7twpEw2nhBn+U+VDilwQMo+IyfmOB
	B09/oygGPfz/U2BjNTfhmRMwN0DUFv9XlZ0b6yDLEhjWEOCc/GtJUojM+p+3z1H1ScUUZTDSZkw
	kBdEKJmVx9q9OUtaKVPQOSpBMhOUwZZ/lM8AObpjD4lIEW2t2e6+G5UqywsUMzwgmKonDmUZ3Es
	W4T/rTzATPI9nYJMdPkNlTwvNI8sSwUM2MnF5oZGde1vICWB99VjJntifIwCH4O90WPD6o1anlu
	iLr1hIBRWjMo+TIh3Vu8pfxdxlhiWCAR3Ed5cJr5ame4cKIASDGEusibfArw1yEJOhdV1I43xAa
	BCSxLzh14GyMF7nCTWaTXA2/odcxuAPIdzn/aL4tEd3xMM/PkrOSnDOpDuhWLCyhKVeQQMqr8Qf
	miUW1hV0I89+o0VPucJoeCiHktLI9b7LrQoevySSlI6P6SPXBMfPRdVMEdzkCOImyK3HCJlW63h
	Ad9o6/zqFJL8Z0ZC7S7cdGs+VDHVqNUZxoFIDJnShkohvi+Dc8NW4PSalSwzIfC8Y4baK3/yz+u
	XMs3IOErDmxaajs9P2nyyptEdmZmeiH6s2wlrvFlf/XmKZZVyp9OkvTUSmWP1zKoXRpdQC33atB
	U4iW0jUgMs1XEsGaoCh5JV94=
X-Received: by 2002:a05:7300:6115:b0:387:55b4:75f8 with SMTP id 5a478bee46e88-389e36acbb6mr2625632eec.39.1796993541383;
        Fri, 11 Dec 2026 04:52:21 -0800 (PST)
Received: from localhost.localdomain ([2804:7f0:b101:e75a:68b3:965b:6ae8:f2fd])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460b94sm8621562eec.3.2026.12.11.04.52.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 04:52:21 -0800 (PST)
From: Joas Antonio dos Santos <joasantonio108@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ALSA: hda: hdmi: Protect channel-map put against runtime detach
Date: Fri, 11 Dec 2026 09:52:17 -0300
Message-Id: <20261211125217.14049-1-joasantonio108@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

hdmi_chmap_ctl_put() checks substream->runtime and then reloads it to
read the stream state.  Final PCM close clears and frees the runtime
under pcm->open_mutex, while the control callback holds only
controls_rwsem:

  Control PUT                         Final PCM close
  -----------                         ---------------
  snd_ctl_elem_write()
    down_read(controls_rwsem)
    hdmi_chmap_ctl_put()
      check substream->runtime
                                      lock(pcm->open_mutex)
                                      snd_pcm_release_substream()
                                        snd_pcm_detach_substream()
                                          substream->runtime = NULL
                                          kfree(runtime)
                                      unlock(pcm->open_mutex)
      substream->runtime->state
        NULL or freed-pointer access
    up_read(controls_rwsem)

Commit bb4834d5242c ("ALSA: pcm: Protect channel-map reads against
runtime detach") fixed this for the generic pcm_chmap_ctl_get(), but the
HDMI codecs replace the put callback of the same control with
hdmi_chmap_ctl_put(), which has the same pattern and was not converted.

Copy the stream state under open_mutex, as the generic get does.  Use
trylock with -EBUSY for the same reason: snd_pcm_dev_disconnect() takes
open_mutex before removing controls under controls_rwsem.

Fixes: d45e6889ee69 ("ALSA: hda - Provide the proper channel mapping for generic HDMI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
---
 sound/hda/core/hdmi_chmap.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/hda/core/hdmi_chmap.c b/sound/hda/core/hdmi_chmap.c
index c897fc443467..062e3d945650 100644
--- a/sound/hda/core/hdmi_chmap.c
+++ b/sound/hda/core/hdmi_chmap.c
@@ -779,6 +779,7 @@ static int hdmi_chmap_ctl_put(struct snd_kcontrol *kcontrol,
 	unsigned int ctl_idx;
 	struct snd_pcm_substream *substream;
 	unsigned char chmap[8], per_pin_chmap[8];
+	snd_pcm_state_t state;
 	int i, err, ca, prepared = 0;
 
 	err = chmap_value_check(hchmap, ucontrol);
@@ -793,9 +794,18 @@ static int hdmi_chmap_ctl_put(struct snd_kcontrol *kcontrol,
 
 	ctl_idx = snd_ctl_get_ioffidx(kcontrol, &ucontrol->id);
 	substream = snd_pcm_chmap_substream(info, ctl_idx);
-	if (!substream || !substream->runtime)
-		return 0; /* just for avoiding error from alsactl restore */
-	switch (substream->runtime->state) {
+	if (!substream)
+		return 0;
+	/*
+	 * PCM disconnect takes open_mutex before removing controls.
+	 * Use trylock to avoid a deadlock with controls_rwsem.
+	 */
+	scoped_cond_guard(mutex_try, return -EBUSY, &info->pcm->open_mutex) {
+		if (!substream->runtime)
+			return 0; /* just for avoiding error from alsactl restore */
+		state = substream->runtime->state;
+	}
+	switch (state) {
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 		break;
-- 
2.39.5 (Apple Git-154)

