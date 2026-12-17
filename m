Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489965;
	b=XRjicS10loB9P++ZCLJWeGtKGICTvbUg7l8F0iMIuLZ01ov0fmyG7pFBSR2CisesRsrq
	 gkadOr9nrm5XlhXCvMppRkO6pH9ERYT58a197dXHXV9oQqQir2ZDsmiiKI0HO1R5N4bnc
	 894e+3YOl9el7b4mFVBWpyhDMTGNUssfVg8LhIyY7103OkVw7kluzNxGtgNMQJ9ToPe4Z
	 WasiPv4yDzUx1ZPDJgcSqC3Jxv1BrDW1DrbtlPojv4Qk5Mg61yBo9LbQS/z8qDw31LtRo
	 zi72DCD49Fu3/yj94NtBHqURg9RAxNL3ClTAvsI5f2bD4Xbe9EXF9Ak8Wz23GN00TfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
	b=ahbLL6id8//VJEn76Sw7FQUUPDNONUzYOstX3Qoj1yNwJBvs3opQ/QZrOuymM+oWSrfu
	 CMoIESi7QyJVzlFAV/i67EkJpJ4eYxAgAOCSGyJ82zUq6BJU50+/LytJ102ntcDwoHoTc
	 qJ6YFZ30OoTX8P3hAOpKMRxcS1V9PWC5WH33bfwsypBcUxGKhPxkCL3MrJo6a1gc+IXZQ
	 J809t9PHkwmcR7HTt+lTKTe+0mQud6QSUoSvlmteAJY8pGitwmYoawAKZH3S1LsQJo0D/
	 sYqFSb6VoVqTxlbHjr7zLprzMs8cEd8PUhPgqRQWyNaWyi6ubLFTaQ1OkiwlIGi5ARQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjV7bE;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28824606A322
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28824606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlDjV7bE
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5602618c178so5479221cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:46:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489963; x=1798094763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
        b=nlDjV7bEJna83aIh4rzsCtWtUXin/KFrFuaTPYm9gT1VzP5t273qDw1xXbdl/TimXT
         N48RoT1cVFIAWPpIvIAIBUC3RYWpDNWJW+AorJ//2G9SV2cUxw4HK/jkICcpVDEp8N7d
         GP4FQYJJbNsq8M3Us8dECiJUK8zVmdXvbCBqrgh9rTGnVwQ2jzkj7Q9Y5FTn+ZHPSUSj
         ApouOlZrYCrRhdFN9HtKr5Y4WejxmqpTfPViCxnI6KHYro5wwwQQ7tNRMoLOL+VqKCqs
         7++RYtofAjZYu0SvDXcuRrhxDt9gdhzGRUZc4qo9aUdRmT4S6ogTjc46kUQLn7eIbqFU
         0uIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489963; x=1798094763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+tcVVArEihSXi9khGDfw4a2lZs31CTnmGw9cXX0ExWU=;
        b=wE6QUwSuiA7f5ZhHCErjh7Qz8gmjB+i3qSoHIwpLvsagODRrFuzl2b9nJKXr3Ns+GJ
         vwMTLnAtJe4yB3ipNlKtOU3/MScmJxwdmzmrcvHm73H4qxYIAVgI3Qd3wN0aWWNmegx8
         w+CPxLOju6yCR98rG/QDca0dMuthO7Av+/HTh1Qrry3dsUc5J0poWMqiqfsD8YdcIfsy
         O3kYPsTwHahpZw+Q1Icya9l+eaUI+z+gKY16NwrooSzHdHx1U2b8zhZLHAtqfEiAxAfs
         hOErJFleys+yjqdPpQ3KMd1bhOHPJCt88B8EMov21m9oXWizuMjG9VwpGO3EdGAZV6Nz
         9DZg==
X-Forwarded-Encrypted: i=1; AL+hErG7cGySmVU5qXIOKcyzENezTQKtUYFYBvENNFnAZU/eGl5skeyJ5uUbSxlwbkoHiI6a6JLBBBDhvvHcUYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHO6vTiTCNBUaaJW9tZDf5ti8AWIC3L2H8XvXQ0gkRcApemG+Ir
	oltGvwK8zULDB3zEGT9uOhBmX6XSpoh8+9IeP8DKMyqKRt3gKShk9gFkOdYkg8Rb
X-Gm-Gg: AZFdTZdYZsKq1gZpWTBlhxijNOPxgOACvxt2A1m8Q7E7l082wPexOOn2sUj/RsE9vuy
	aulSQz8+G8XctRkQMrQxwiCfs7KzbM61QKYYaMkWEOD+kfOuOa0RdYWFSPakZZ20X8bka8w2ggz
	9iP2qFg030ZoebMhguLHdk1X1P+xtOypaqow/GNE9Udu7EhbyoWJz5YZ6NCBOv2C0qRZM5OnSVQ
	NRiqKiHh3vcRIKLtEMvbzNyPaFSjtmr5P5dNc/YueWnK6vJocmUVI87bgwZfd5kcHvLjr2+vJDk
	JuV/m2ZsY1xUkwqKzAzSnmqMJPlEhUPvQebiTvUOWHLq0ZQpXrn3KSgxXz0ff2Ml2y4xP3f1zTy
	aD8fiGjTa8WfeTX9iwDELi27oLVY74MlDJvQTDvzGap1TR7d3aFutMYFKiqamzBmZTeP3BUQ/aL
	narr06mqstZ2pQs4wGAwsqhxBFp0kfEVbCbRV1FrK+BCLCth8bhkjOTzgqXvL6rwity9ClMC0gl
	q1cG7bs3YXyzT3AizlWkVDcQmI0GFxcMK4O38xKTMhF5Yj7IjiTRNkTtIBBEIU4T3PJEF1Xt1Bu
	WOjmvgvfxT2fSroR19I7rPGhCsy2EXsz2CLlpZWUOYf4Yw9vN4l+sqUot7OSjMLG8Ty43oW7kbJ
	b1FzHByU=
X-Received: by 2002:a05:622a:408f:b0:55e:c53e:6b59 with SMTP id d75a77b69052e-56050b04937mr11111801cf.77.1797489963049;
        Wed, 16 Dec 2026 22:46:03 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm36813636d6.4.2026.12.16.22.46.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:46:02 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jean-Francois Bobier <jean-francois.bobier@laposte.net>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Riccardo Mereu <r.mereu@arduino.cc>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] ASoC: qcom: q6afe-dai: start the DisplayPort AFE port on trigger
Date: Thu, 17 Dec 2026 11:45:38 +0500
Message-ID: <20261217064538.73952-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064538.73952-1-vladislav.poplavskiy2004@gmail.com>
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

On a Xiaomi Pad 6, starting AFE port 0x6020 fails with -110.
The CPU DAI tries to start the port before the codec enables
the DP audio clock in its prepare callback.

Start DISPLAY_PORT_RX on trigger and stop it in hw_free before
codec shutdown. A timed-out start can still complete on the DSP.
Try to stop the port before restarting it after a failed command.

Fixes: 98a8920e7b07 ("drm/msm/dp: reuse generic HDMI codec implementation")
Link: https://lore.kernel.org/r/42emyzl5p3kpvq7e3b7npaaghl62r4skrpdflszk7v3jagexal@6jdg6h27eofw
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 67 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 63 insertions(+), 4 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..432b97c95914 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -31,6 +31,7 @@ struct q6afe_dai_data {
 	struct q6afe_port *port[AFE_PORT_MAX];
 	struct q6afe_port_config port_config[AFE_PORT_MAX];
 	bool is_port_started[AFE_PORT_MAX];
+	bool dp_state_unknown;
 	struct q6afe_dai_priv_data priv[AFE_PORT_MAX];
 };
 
@@ -384,6 +385,21 @@ static void q6afe_dai_shutdown(struct snd_pcm_substream *substream,
 
 }
 
+static int q6afe_dai_port_start(struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	int rc;
+
+	rc = q6afe_port_start(dai_data->port[dai->id]);
+	if (rc < 0) {
+		dev_err(dai->dev, "fail to start AFE port %x\n", dai->id);
+		return rc;
+	}
+	dai_data->is_port_started[dai->id] = true;
+
+	return 0;
+}
+
 static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 		struct snd_soc_dai *dai)
 {
@@ -404,6 +420,11 @@ static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 	case DISPLAY_PORT_RX:
 		q6afe_hdmi_port_prepare(dai_data->port[dai->id],
 					&dai_data->port_config[dai->id].hdmi);
+		/* The DP codec enables its audio clock later in .prepare(). */
+		if (dai->id == DISPLAY_PORT_RX) {
+			dai_data->is_port_started[dai->id] = false;
+			return 0;
+		}
 		break;
 	case SLIMBUS_0_RX ... SLIMBUS_6_TX:
 		q6afe_slim_port_prepare(dai_data->port[dai->id],
@@ -438,12 +459,48 @@ static int q6afe_dai_prepare(struct snd_pcm_substream *substream,
 		return -EINVAL;
 	}
 
-	rc = q6afe_port_start(dai_data->port[dai->id]);
-	if (rc < 0) {
-		dev_err(dai->dev, "fail to start AFE port %x\n", dai->id);
+	return q6afe_dai_port_start(dai);
+}
+
+static int q6hdmi_trigger(struct snd_pcm_substream *substream, int cmd,
+			  struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+	int rc;
+
+	if (dai->id != DISPLAY_PORT_RX || dai_data->is_port_started[dai->id])
+		return 0;
+
+	switch (cmd) {
+	case SNDRV_PCM_TRIGGER_START:
+	case SNDRV_PCM_TRIGGER_RESUME:
+	case SNDRV_PCM_TRIGGER_PAUSE_RELEASE:
+		/*
+		 * A timed-out command may have completed on the DSP.
+		 * Try STOP first, but let START determine the result.
+		 */
+		if (dai_data->dp_state_unknown)
+			q6afe_port_stop(dai_data->port[dai->id]);
+
+		rc = q6afe_dai_port_start(dai);
+		dai_data->dp_state_unknown = rc < 0;
 		return rc;
 	}
-	dai_data->is_port_started[dai->id] = true;
+
+	return 0;
+}
+
+/* Stop the port before codec shutdown turns off the DP audio clock. */
+static int q6hdmi_hw_free(struct snd_pcm_substream *substream,
+			  struct snd_soc_dai *dai)
+{
+	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
+
+	if (dai->id != DISPLAY_PORT_RX || !dai_data->is_port_started[dai->id])
+		return 0;
+
+	dai_data->dp_state_unknown = q6afe_port_stop(dai_data->port[dai->id]) < 0;
+	dai_data->is_port_started[dai->id] = false;
 
 	return 0;
 }
@@ -730,7 +787,9 @@ static const struct snd_soc_dai_ops q6hdmi_ops = {
 	.probe			= msm_dai_q6_dai_probe,
 	.remove			= msm_dai_q6_dai_remove,
 	.prepare		= q6afe_dai_prepare,
+	.trigger		= q6hdmi_trigger,
 	.hw_params		= q6hdmi_hw_params,
+	.hw_free		= q6hdmi_hw_free,
 	.shutdown		= q6afe_dai_shutdown,
 };
 
