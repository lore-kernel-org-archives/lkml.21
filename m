Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438789;
	b=Omcc0aKfa3zSvV+O3nCuhh8jiY2Ots6WshgbolAfls6PWlwclW97aub199Dw5LUB5oYq
	 v/ifCe55kg2qSlifo6p1uhxWbcHPyevjMixQbT4vw8sWFCg8bBkxdOZrj/X4M22bNkhDh
	 +qqDpYqbTN9gvD7ilYFc8I6ayK0/sAnS8ApYFBkMlX9LEDv3jKNF3Mwd+4aW2M9qJ6lmx
	 o/+LYARI5TxGPA37jGbUtpjAq+MLcspcfeyb4MsbTJVsP1KSDtRK7cIlH2ROuFKuTq8gH
	 vO1NMsl8XHYH4ZmNl5nxt5V9N+7j1RbcvEKux74YWpThi7Lms8QPZgz1fZmGKEAXohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Language:Content-Type:Content-Transfer-Encoding;
	bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
	b=GqR7FO+cTbir+qVShzJ2iQtaKD7FMcXA70Fse2WHa4k31Zn0C8nLbzzLivdug26HUckS
	 t25SgD77lbbPdv7mEekZhcG/jih++fd+7esepISyaB/PT9OIdVuAKy5zT3r0wdA5wEmuY
	 rRbI4lgXhYyPesCUdD/2RgeCMa/C5ys/kR6d4EWb28XCn78iZzVQ//5entNk0GKTrCKqH
	 foltV/iDSRd4xd9dAOyS8+s8zfRZ/C/ESnLFD1rh579iIHEV0VwHFjdgjjucL7vrwkbyu
	 AIPPICsBZmb8f/GO5YhB0lfW0ARfK7TIr+4sl03kCqege3+hmVOWk1GPKX4Ubn8tDiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KETHTgKs;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25005606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25005606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KETHTgKs
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86621a2b4b8so338220a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438788; x=1798043588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
        b=KETHTgKsZU2OEo5rlw4cQM263mOo5q3GggimD7vtV9du2qnprJTXV83ivtHBciKrYQ
         VR4sEcgxOHXv/rIqQnKwX4+HDd2eoprV1C0zg11o3Rn1dpYhnzRRcyBV/Gg1RsYJtFZf
         jaNJcmL4dgojxHCmlsrq9l9YEKYGR8HUmZYXLWsou7KS3i3MjjzajpSt0Tg1/9heKWc3
         F4fKuGo2Rm6nD7uNfX2/XWQ64bw7Umo2cMB8NsewYFz0I7g0OvZ8zt3d07LXpQg2oHEY
         BkZHSdqtXdVuSI7hfx5FF64RZofyXCKkpEY7RCDfJ6D1E/yWzMSxJ7mGPmyQom5BKz9y
         G3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438788; x=1798043588;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+g2HTa4OaKykmBXRWIEcoDeDRyr1Dn/xV+njrzYH7/w=;
        b=rQRlsW7e0dqmlyO9hIYQbO+ig3sHJyFVwfA4ddzn6foRGtQvKS5IXalvC1rDWzq+HA
         hZNyO2L+PUJancXoUVpIrSbmB5e7t80+mKlRKND7rUhF51GA9KZy8wm8X6jLJWq8PZff
         UiWCtLYAvfEPokMlS5UsLQaYgNxz6ISNK2n8mmufgXGooLwNAYxoi7ZWWltFO9RYwqmV
         hMJDPRyvXs2XhvB/ON5E2SWwcma7Vhx3rOgp7Bj2dXuELsn1XG8tXbKWyxtVGL/0jOhZ
         d6+LG4m5p2nIumfbj3GbiMgZui4x9G9HFMPHyBqX5cCkPcISelfXjjSC3X0LZ3MLhzxo
         JaaQ==
X-Forwarded-Encrypted: i=1; AL+hErE/09F71Z4V6AGrvR5qWsC9O51h/6AL505ejU7ET2aYlwYMARJomSYihZBieCaOT3kKLoCSeYTkDR4TzDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+BSMw5lWVmkVXWRJINKon4ul+ICrTs7L8Vwx4xP7S5D51KIuG
	gOr3Jhc5U7jd0wONi7zjDtgrK7D2ZANZPKD0cOGBVlnuvAScIX+frc2gBTzIlcC3
X-Gm-Gg: AZFdTZeUzI4Js/vSNA3LF1qSPUT+t7FujoJ0TOv05fMznFd4TVDrGo5tKpX6fs0w8B+
	Q6E1dFNu4+G9WqEahh8mpRjP7Izwd61IqjaH+L4uU6d82d3b0FBzzMaXM15KDSmk+qhUBn4PtRe
	2hqIxmeqn8AaXEk5FlZC2ojTrYdbAa+9u/e6TsZjSTYnIJyR0LYfxxHlrc0roK7Vdhlb9d0aPKK
	F4k3EmCFdM/oy9tCMrL5tBL4A5Mk7IVSDpVsQLT8V46VMs5eOAM3Ay3eFxoeEdL6ZGGxTYXdYWf
	oYBiTvErAqho22aX3e0FoV9VyzdAiq8UT98kiH1lt6t5EnOjJPai1a8OxYhCWqGCMy4yYXJXu1s
	StqZywiwjqxeuLYsZ8vuPaXjGd7FL0NFDc7vT7GE9fRKpyOUKw8uLI+2x/6HZfvT0XxfsUy8txC
	JOlpqQ4Yo3hwyfmZtxGGRN2MiGMHzhrYudR8bMjFHwZ3aBLfNNzd/BWQVTEVt4mS+Tn5W5pk7Si
	Q91rTaU7RqrXOoF75vdQSSAaEw36NydWp077a6VZsdo9H6hKq8+nOhVZNLiqwaC7olXbzgcr30R
	kvmmmLu5gniG1y73U3Qj7I332/UKkKrbL6BoCFXdeVA8gqJezAJggCsNH3NKeusp6fQ8LoGRPtH
	fDuUc1Y9V7cbteT8oZTz8AS6stbxok+q+2+NYgTpD/xp9pA==
X-Received: by 2002:a05:6830:270b:b0:81f:138e:77a0 with SMTP id 46e09a7af769-8661cc8d509mr2124855a34.24.1797438787896;
        Wed, 16 Dec 2026 08:33:07 -0800 (PST)
Received: from [192.168.1.149] (174-20-121-108.mpls.qwest.net. [174.20.121.108])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596146f07sm6073616a34.5.2026.12.16.08.33.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:07 -0800 (PST)
Message-ID: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
Date: Wed, 16 Dec 2026 10:33:06 -0600
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Tim Helgeson <timrs2998@gmail.com>
Subject: [PATCH] ASoC: Intel: avs: Limit volume module lookup to the control's
 widget
To: Cezary Rojewski <cezary.rojewski@intel.com>,
 Liam Girdwood <liam.r.girdwood@linux.intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, Mark Brown
 <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, amade@asmblr.net,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: es-ES
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

From: Tim Helgeson <timrs2998@gmail.com>

avs_get_volume_module() walks every active path of the device and
returns the first peakvol or gain module whose ctl_id equals the id
of the control. The ids come from the topology, default to 0 and are
meaningful only within one path template, see
avs_get_module_control(). The paths of all cards are on
adev->path_list, so a volume or mute control of one card reads and
writes a module of another card.

On a Google Pixelbook Go (max98373 speakers, DMIC) each topology has
one volume control and neither sets an id [1][2], so both are 0. With
only capture running:

  amixer -c DMIC cset name='DMIC Volume' 100%
  arecord -D hw:DMIC,0 -f S16_LE -c 2 -r 48000 rec.wav &
  amixer -c MAX98373 cget name='DSP Volume'   # 2147483647, max 1073741823
  amixer -c MAX98373 cset name='DSP Volume' 0 # recording goes silent
  amixer -c DMIC cget name='DMIC Volume'      # 0

With both streams running, both controls act on the module of the
stream that was started first: 'DSP Volume' changes the microphone
gain, or 'DMIC Volume' changes the speaker gain and can set it to
twice its maximum.

Search only the path created from the template of the widget the
control belongs to.

Found, fixed and described with the help of an AI coding assistant
(Claude Code).

Fixes: ff04437f6dcd ("ASoC: Intel: avs: Fix module lookup")
Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/i2s/max98373-tplg.xml#L120 [1]
Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/dmic/dmic-tplg.xml#L571 [2]
Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
---
Tested on a Google Pixelbook Go with 7.3.8 (Fedora 7.3.8-300.fc45,
snd-soc-avs rebuilt with this patch, W=1 clean): capture only, and
playback with capture in both start orders, with the default and the
obsolete card names. control.c is identical in 7.3.8 and in this base.

Not tested: the mute controls (no topology here has one), other
boards, a build of for-next itself.

 sound/soc/intel/avs/control.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/sound/soc/intel/avs/control.c b/sound/soc/intel/avs/control.c
index 370069247..2f862410e 100644
--- a/sound/soc/intel/avs/control.c
+++ b/sound/soc/intel/avs/control.c
@@ -21,14 +21,20 @@ static struct avs_dev *avs_get_kcontrol_adev(struct snd_kcontrol *kcontrol)
 	return to_avs_dev(dev);
 }
 
-static struct avs_path_module *avs_get_volume_module(struct avs_dev *adev, u32 id)
+static struct avs_path_module *avs_get_volume_module(struct avs_dev *adev,
+						     struct snd_kcontrol *kctl, u32 id)
 {
+	struct snd_soc_dapm_widget *w = snd_soc_dapm_kcontrol_to_widget(kctl);
 	struct avs_path *path;
 	struct avs_path_pipeline *ppl;
 	struct avs_path_module *mod;
 
 	guard(spinlock)(&adev->path_list_lock);
 	list_for_each_entry(path, &adev->path_list, node) {
+		/* Control ids are valid only within the path template of a widget. */
+		if (path->template->owner != w->priv)
+			continue;
+
 		list_for_each_entry(ppl, &path->ppl_list, node) {
 			list_for_each_entry(mod, &ppl->mod_list, node) {
 				guid_t *type = &mod->template->cfg_ext->type;
@@ -59,7 +65,7 @@ int avs_control_volume_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_value
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_ipc_peakvol_get_volume(adev, active_module->module_id,
 						 active_module->instance_id, &dspvols,
@@ -105,7 +111,7 @@ int avs_control_volume_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_value
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_peakvol_set_volume(adev, active_module, mc, input);
 		if (ret)
@@ -142,7 +148,7 @@ int avs_control_mute_get(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *u
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_ipc_peakvol_get_mute(adev, active_module->module_id,
 					       active_module->instance_id, &dspmutes,
@@ -188,7 +194,7 @@ int avs_control_mute_put(struct snd_kcontrol *kctl, struct snd_ctl_elem_value *u
 	/* Prevent access to modules while path is being constructed. */
 	guard(mutex)(&adev->path_mutex);
 
-	active_module = avs_get_volume_module(adev, ctl_data->id);
+	active_module = avs_get_volume_module(adev, kctl, ctl_data->id);
 	if (active_module) {
 		ret = avs_peakvol_set_mute(adev, active_module, mc, input);
 		if (ret)

base-commit: 31973b9a3c0189d1ba4dcebc0c0cf50df5940a52
-- 
2.55.0.windows.3

