Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317759;
	b=twuS9iP8NZ16WYyzY54B6Oixh6yEFsi2id4x7w9CmTk8H1pIwgIc79nL4RQvGCRuS9vR
	 yR7xDyrn0AahC0qkvHtz2XtJA0DChhhhBhxaTwArczgEMM/8Ji4VbDKh2hyDHbBn7R0DJ
	 pMjLKx/edi5lGAnMkqz6k4VktGqWWjYZg1j/+z6vF2gBDsUPdOWNpvvkxxLd7UZaJmfH2
	 2QZqSOT98qB99ngwzsHz/v/P1D7HMN0ybQFHAR0wZ2J6JV2SXEkOEEjsMGJDc2F3I1tZx
	 YVLlFnz9ZKQUGQMSryzdcd4wo4sesHvzfunqOOdorCsf5x0NutAKaEH/KrcusI4gTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
	b=IHYxDBFAhl+KoFoMuvr8MRy8rNXu8ARfBqe/DukTrrcnKhahdNd38eiTUbv9q/2EjNkA
	 Seq0XH6ycCO1jwlMpw6mqKVQoVM7R7w2KLIBmsES89uS9j9dZV2I6ENDOiV8U/iNh8vje
	 X//WV9PJ/pyPAQqAAQVMMzzKGMIQ1/jyD2k+eGfJzqA464J7ESAY5xbDAjAypCFAJGXyV
	 K94v/Gh2h3ERdmoVNKe7flfe9YuCd3fKL1K/MkPgtEwLgi+C/Ib22oJvuWGHBgsZFC3gU
	 jT7gsrGMly+yEyPmlbYhXP1KpPb/HfG4S6SlFuuBDywhanbj4CRNfuboiwTrYZ96nLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Wo/r6MDw";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043A5606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wo/r6MDw
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5cd9b3131so261596c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 09:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317758; x=1796922558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
        b=Wo/r6MDwLfpKvDrVthUzQGYKKGz/ylar/Mhnu8xxd0qapEcphmwjzNEbuFgxKo1zIu
         7uPKLTIr3S7Ew0qKPh6YJREeH0cDa2xNsj+amv5hpaf8/VYyd3M5idsSMbTnRfgWokFc
         CNfXbhnCXWfAMih+I0JhcPCJlLF9QqCAMCGpvXgslulN/4KmFYOPq3MxGRBgq0lFFA0/
         VvcyyZw1jZN5KkNrN6rRlXcg0d0c+9yDTs2d1GgL/aBI6FW4GCXBpZ+yTrsl9WuMGjYN
         Z5EW5qBm4ViERAz8n+Ec42TWI9O5dVBy+U+xToyVK8QPwcvVQsw84/HAXw8u+f/2NW/k
         H/lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317758; x=1796922558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/CrjAX7jo4nBteWWCeCR5qyZsiH0sWdNxT7DDXR5jg=;
        b=k7SU0EQXRXZK2zQu5WKFe9U/KWGLanCcdR/iNv3hgHXb6TcU3O/Vhs0lamqUXpNDrJ
         iBhXPO9JwVMp8xUP6MFzSIPkBQmYYX1NN4fo2wXpevVRvDgaMkmGgpUg8LWr1OaQlPGn
         jUz+izlueRqbK0luquQ9zZgD+pMPNDOJsQ+QTy5dIFKdpfEgA3IRBKIF5/NlZ7kD70ZW
         MF0ocxj/R9etSuu1BO8e8uJE0/LgErV3bkoPPBk4STzt50uMp1Vb9F6H+eqHdmGjAHkC
         8oe150yfRJwmNooQY4BJb237VgytG/Si0QA4kKPJGY+ZK0oAPv4RPxVsucNeNn6JvIjI
         sAVA==
X-Forwarded-Encrypted: i=1; AL+hErG3j3kLmWkrVPa6L1xw7l2g4Drz+puGXv+5/4Wxag1EHwofNAhR+uTXMfuQm1+VhLHS+u/SSCBWp6J4mcI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aFp0Eaez2aCELgZf+2sKiUETvyIJGIIDrSji7YktvjsFfLOoz
	nDRznlrfXmDF5ZgpJTTs6Rp10IhT3a+GQ/hArJh6wqSwBNQhujOIy125bH50uQ==
X-Gm-Gg: AZFdTZc4JiHkS37o1FMIeQa35Z3ErtE0/Ds2J4f2ZAGj577+tj/QF0QDEtPvCYgJ6xM
	29/sVFcC/BzYdExndaumg7Rbnfth8LJnkDC9nrc7E2OzcIPlDoN/TCjOjn6p/rcNt3oq3zMy8Lc
	lwvD2VtmHUd9l+v6upLvjfI3os/nfpQ0RKuv+7sj/3Fkz5+SA0EyCbd7zn4ARnzquw5Oh+6K4RX
	YnB59oEsT0wvu/NQz6Gb/bkOdvhvuvPWPVJiy9XGIg+GkkBXiB6JXs9A+swxjr7cECjd1unxFXw
	Jc2otp3iK1ggwatX3djJO+InttvIHtCsANa9aagW1xAo+QuEPxxPwBoatug6kXpr3fvpaKt/7hc
	mLovDmSPeUsqz9X/K52QCJAsqgWJExC9/E/+Hm4atKROUw6RVABZ9FQFBuj6efe+cJPoMJlHSMA
	ngf2Sk/xwX+wWGahE9NJ3dpLMIVIEH1LkaM/PxzEvJxTuu1T8Otw7Z5w1pgSIuHQwgRJ4cy43WX
	HjgN6FjFZ0SAkWJTyKoUQd+r2tCp/w8XWJeskPNNVsqPsyMMYvKIxsFpVQIzd8EcjlKr4pAXJh8
	LkLFrN38T/DYOVFwMXEdKB4Yx4TyqjtcbSmj2uCfT6rFhBqICNCc
X-Received: by 2002:a05:7022:b1da:20b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1b5ceba2877mr2158834c88.0.1796317757886;
        Thu, 03 Dec 2026 09:09:17 -0800 (PST)
Received: from localhost.localdomain ([103.149.158.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm123486453c88.6.2026.12.03.09.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:09:17 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: perex@perex.cz,
	tiwai@suse.de,
	lgirdwood@gmail.com,
	broonie@kernel.org
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Subject: [PATCH 3/3] ASoC: codecs: hdac_hdmi: Update codec read API callers
Date: Thu,  3 Dec 2026 17:05:02 +0000
Message-ID: <20261203170741.3873-4-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-1-sreekuttan2156239@gmail.com>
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

Update callers of snd_hdac_codec_read() in hdac_hdmi.c to use
the new status and output parameter interface.

Check the return status before using codec responses and handle
command failures appropriately in port selection, power
management and vendor-specific verb operations.

This ensures that codec read errors are handled separately
from response values.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
 sound/soc/codecs/hdac_hdmi.c | 72 +++++++++++++++++++++++-------------
 1 file changed, 47 insertions(+), 25 deletions(-)

diff --git a/sound/soc/codecs/hdac_hdmi.c b/sound/soc/codecs/hdac_hdmi.c
index f7922ffaad97..8dad9f1644f8 100644
--- a/sound/soc/codecs/hdac_hdmi.c
+++ b/sound/soc/codecs/hdac_hdmi.c
@@ -241,8 +241,15 @@ static int hdac_hdmi_get_port_len(struct hdac_device *hdev, hda_nid_t nid)
 static int hdac_hdmi_port_select_get(struct hdac_device *hdev,
 					struct hdac_hdmi_port *port)
 {
-	return snd_hdac_codec_read(hdev, port->pin->nid,
-				0, AC_VERB_GET_DEVICE_SEL, 0);
+	unsigned int res;
+	int err;
+
+	err = snd_hdac_codec_read(hdev, port->pin->nid,
+				0, AC_VERB_GET_DEVICE_SEL, 0, &res);
+	if (err < 0)
+		return err;
+
+	return res;
 }
 
 /*
@@ -253,6 +260,7 @@ static int hdac_hdmi_port_select_set(struct hdac_device *hdev,
 					struct hdac_hdmi_port *port)
 {
 	int num_ports;
+	int selected;
 
 	if (!port->pin->mst_capable)
 		return 0;
@@ -271,7 +279,11 @@ static int hdac_hdmi_port_select_set(struct hdac_device *hdev,
 	snd_hdac_codec_write(hdev, port->pin->nid, 0,
 			AC_VERB_SET_DEVICE_SEL, port->id);
 
-	if (port->id != hdac_hdmi_port_select_get(hdev, port))
+	selected = hdac_hdmi_port_select_get(hdev, port);
+	if (selected < 0)
+		return selected;
+
+	if (port->id != selected)
 		return -EIO;
 
 	dev_dbg(&hdev->dev, "Selected the port=%d\n", port->id);
@@ -740,15 +752,18 @@ static struct hdac_hdmi_pcm *hdac_hdmi_get_pcm(struct hdac_device *hdev,
 static void hdac_hdmi_set_power_state(struct hdac_device *hdev,
 			     hda_nid_t nid, unsigned int pwr_state)
 {
-	int count;
-	unsigned int state;
+	int count, err;
+	unsigned int state, res;
 
 	if (snd_hdac_get_wcaps(hdev, nid) & AC_WCAP_POWER) {
 		if (!snd_hdac_check_power_state(hdev, nid, pwr_state)) {
 			for (count = 0; count < 10; count++) {
-				snd_hdac_codec_read(hdev, nid, 0,
+				err = snd_hdac_codec_read(hdev, nid, 0,
 						AC_VERB_SET_POWER_STATE,
-						pwr_state);
+						pwr_state, &res);
+				if (err < 0)
+					break;
+
 				state = snd_hdac_sync_power_state(hdev,
 						nid, pwr_state);
 				if (!(state & AC_PWRST_ERROR))
@@ -1401,38 +1416,40 @@ static int hdac_hdmi_add_pin(struct hdac_device *hdev, hda_nid_t nid)
 
 static void hdac_hdmi_skl_enable_all_pins(struct hdac_device *hdev)
 {
-	unsigned int vendor_param;
+	unsigned int vendor_param, res;
 	struct hdac_hdmi_priv *hdmi = hdev_to_hdmi_priv(hdev);
 	unsigned int vendor_nid = hdmi->drv_data->vendor_nid;
+	int err;
 
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_GET_VENDOR_VERB, 0);
-	if (vendor_param == -1 || vendor_param & INTEL_EN_ALL_PIN_CVTS)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_GET_VENDOR_VERB, 0, &vendor_param);
+	if (err < 0 || (vendor_param & INTEL_EN_ALL_PIN_CVTS))
 		return;
 
 	vendor_param |= INTEL_EN_ALL_PIN_CVTS;
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_SET_VENDOR_VERB, vendor_param);
-	if (vendor_param == -1)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_SET_VENDOR_VERB, vendor_param, &res);
+	if (err < 0)
 		return;
 }
 
 static void hdac_hdmi_skl_enable_dp12(struct hdac_device *hdev)
 {
-	unsigned int vendor_param;
+	unsigned int vendor_param, res;
 	struct hdac_hdmi_priv *hdmi = hdev_to_hdmi_priv(hdev);
 	unsigned int vendor_nid = hdmi->drv_data->vendor_nid;
+	int err;
 
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_GET_VENDOR_VERB, 0);
-	if (vendor_param == -1 || vendor_param & INTEL_EN_DP12)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+				INTEL_GET_VENDOR_VERB, 0, &vendor_param);
+	if (err < 0 || (vendor_param & INTEL_EN_DP12))
 		return;
 
 	/* enable DP1.2 mode */
 	vendor_param |= INTEL_EN_DP12;
-	vendor_param = snd_hdac_codec_read(hdev, vendor_nid, 0,
-				INTEL_SET_VENDOR_VERB, vendor_param);
-	if (vendor_param == -1)
+	err = snd_hdac_codec_read(hdev, vendor_nid, 0,
+			INTEL_SET_VENDOR_VERB, vendor_param, &res);
+	if (err < 0)
 		return;
 
 }
@@ -1942,6 +1959,8 @@ static int hdac_hdmi_runtime_suspend(struct device *dev)
 	struct hdac_device *hdev = dev_to_hdac_dev(dev);
 	struct hdac_bus *bus = hdev->bus;
 	struct hdac_ext_link *hlink;
+	int ret;
+	unsigned int res;
 
 	dev_dbg(dev, "Enter: %s\n", __func__);
 
@@ -1956,8 +1975,10 @@ static int hdac_hdmi_runtime_suspend(struct device *dev)
 	 * is received. So setting power state is ensured without using loop
 	 * to read the state.
 	 */
-	snd_hdac_codec_read(hdev, hdev->afg, 0,	AC_VERB_SET_POWER_STATE,
-							AC_PWRST_D3);
+	ret = snd_hdac_codec_read(hdev, hdev->afg, 0, AC_VERB_SET_POWER_STATE,
+							AC_PWRST_D3, &res);
+	if (ret < 0)
+		return ret;
 
 	hlink = snd_hdac_ext_bus_get_hlink_by_name(bus, dev_name(dev));
 	if (!hlink) {
@@ -1978,6 +1999,7 @@ static int hdac_hdmi_runtime_resume(struct device *dev)
 	struct hdac_device *hdev = dev_to_hdac_dev(dev);
 	struct hdac_bus *bus = hdev->bus;
 	struct hdac_ext_link *hlink;
+	unsigned int res;
 
 	dev_dbg(dev, "Enter: %s\n", __func__);
 
@@ -2000,8 +2022,8 @@ static int hdac_hdmi_runtime_resume(struct device *dev)
 	hdac_hdmi_skl_enable_dp12(hdev);
 
 	/* Power up afg */
-	snd_hdac_codec_read(hdev, hdev->afg, 0,	AC_VERB_SET_POWER_STATE,
-							AC_PWRST_D0);
+	snd_hdac_codec_read(hdev, hdev->afg, 0, AC_VERB_SET_POWER_STATE,
+						AC_PWRST_D0, &res);
 
 	return 0;
 }
-- 
2.55.0

