Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429953;
	b=SdJsNs+kgCJmhm5AgyRfifXQJ+x1pv3Oi+K0Yhse3PGcfTp2JITPh1pPsMJanbLMS/IS
	 teHSjgg+PIkApHPQ9B9kYigl45HGyRnZ5RZOEPHD5HVsCot+LfDc1T9OioQtd8AVDS8kE
	 ioEzAHzPvycCinE1LFW0L3oLEzACdFDMp3rh4FBDuX6qqCAuks92My/WkhqP7LNgFs0Qo
	 11RVTW1E/PzNftQQlW0Ev0V0UlhIcUrYJu7eFdjuj3HOH6joycnxFdiEBLXFCGTppoIKj
	 wiHO8a4KzJJQpzfQuSXiTw0Hba9+K2N93Gm4mSSBZ+wD4sYaSGsJRpb59uqp77YIAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
	b=M7xhjbQL6Bn2hRlXGVPWzPf4tQDBuFwJ5H2mGUS7LyXfNA/x4SqFushqgyWtoBpdLSbB
	 6S5W6qpJ69IK5V0MsE9yjO961tDUZnok4vcoOTnFQmGSwS42ZOr3vZsCe/idjDZ7QrCyG
	 1l/cAzQOwBWqW+WSKMXlFZMdTbpgPnEqrspE8/MaPQZxeg7joKSA7hSvxoYOCtdJmhCWX
	 A/h2I0v2PmML9cW/lZDzrn5D3hJejj7NMtF07taj+PhH8iiLzhpCZuiykYQzrDj56NzGG
	 Fyz3LibYvUARJfRuSwt5gqSiLLjEthqAICDC34pyoa2zP0qDlwnoHciOU2PwnFd3Y2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWIG+BoV;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D93F60A6F51
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D93F60A6F51
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DWIG+BoV
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86611ce2fabso1030451a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429951; x=1798034751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
        b=DWIG+BoV0DSz9+mUVmcvlwgG8oZBDwwCU+z9XWw21Kc8vHzAOgHdVbnUTqgZf5bNb5
         aoZZF9Nv/UnT1icKNaFeSqsfK1c1vyKfBw46ynjyPHiB7C9T11yPPHNa9CSDw3IU7heR
         ks97evSFJwiuJHTiC9MdoKjkYFtVSlSpXwWj7lLtTwQ9WrdW6kGxLUvF3vnC2fsNODBJ
         KanYnvhGSvvnhKqvY67m7Vp/hFcyRQ7VzOLF/Ja7UkYQ5x9GfJ0wrKYmuwRfsroT8xNR
         akTGIgMBwgOOf7negwAmwRSHfMBSHzkuXk82krZKUbxWr1YK0G6amdo/wKa1h/W52X50
         NJsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429951; x=1798034751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NOdusxG/GDLNtVFua0YVAGJUatgL7oQAbemjyvvovgo=;
        b=XwBA2BmZrJunEl8YzQllCovOTNZVFStIqyJyhM2RNZ2TWOtahRlokjKx0hUIO8DVvc
         JpjPfiAC3aIwEnq7odYyhPWVV5NRzIXdJg3JcVg86U30VT1KABYkB1aYXhLRot2IvSh7
         v2ePUO/W6XCsBmRGYJpXyHkWtegiQr9fzR7iigsTLb9AHUh67eAcm718lBQ27+xLPn1m
         eM4XqJnaTGysng8EIW3Jc3Uw1rjKZ1bRTUcwWP8fVCbI4AePEo3BcWEnLJM+XTaW9O1e
         WBef3aaR22y7OLSpSRvLRjvqDnHmRmuQWGwqcEc5egdsx1s5Y+IXT8ptf+ofwWMWOFjW
         Gh1w==
X-Forwarded-Encrypted: i=1; AL+hErGs0k/I5//6BnCe5HZfeg+rbIUMkLs3OTuSU8api25hWlNYuB68rMMZyxGb0m2ulkXrxqks/7gMJWajYI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGY9sIuk+Ndh8MG333P/9T41Phi2IwJNJyllhomi2Ml+ZXTjR4x
	bWQo3Nsy1rfRWap2T87Cp+sZM+thTG8qHl0tMMyN5ZDGzHubyFAtl/XH
X-Gm-Gg: AZFdTZc3LEr9h+oNWrHYA6yjDzUsyBoUXXCkXCv8areviCsOKUEsBzJYqs9iLAItgOv
	7IziKpDG72+qc374oYOYLL7q6625uussOdJYmO88kQLvwSpQU6gVPHvp0ImKA2NsT3WfZzvXTZ/
	GCahbesbraXJkcHyZxkx6NSwSa+fsQoNWGRx1vDCmCqVcxU+F+/Ppni97uRiZJnNoxnz3vZZIBI
	pNfWqU9A0lAHDNp/YTve8zbQ//SqTtFsSheqgJS8K5yN7Y3eZYzXdppxW4S0tntnql0v/3J/Cwb
	RX9vSepBJ5XyoSaRFqveIGdF0EdB2LD3dU+9iUrltUvprxrp+CJ+KUM5yxmObkfffCROAdprreE
	TLdAevvFjJ1k3t2Jm/E1vxH22S5755NuBcu5ujv1rPckV3l8KONStDaqNxtqDm/TBN/V9WzNJMG
	GxyiNRc/mYF/K85K2O++X0OTKmpySMFb/8yDxS9duyR/iNjREIle2beJ/k40pOaonadT3y/1L3U
	PrwLlkdFcaB5t4j4Q3OHTM2kRJzVuXWCvIxXZtAS9OAwlvQcBpGafQff2mFkmTxwSmeWWMu5gb4
	QlOj+YZTPfXK7zXLBgrbYGzSt4aB3OyrQN5WHmq/VDw64vVAhpi9d6+RxxGS9QT+zvA=
X-Received: by 2002:a05:6830:91d:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-8661cf8aeecmr1838803a34.28.1797429951518;
        Wed, 16 Dec 2026 06:05:51 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:50 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
Date: Wed, 16 Dec 2026 08:05:09 -0600
Message-ID: <20261216140510.908450-23-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

The driver does not restore its controls on resume. A reset-resume
can keep the card while the device loses its state, and the cache
then disagrees with the device. For a cached control, a get returns the
old value. A put of that value on a readable control sends nothing. The
write-only controls keep their power-on values. Replacing the generic
iD14 MkI FU 12 control also dropped the restore that the generic
control did on resume.

Add a resume callback that sends each cached value of a control again,
as restore_mixer_value() does for the generic controls. The usual udev
rules do not run alsactl restore when a resume keeps the card.

As in the generic driver, a failed write ends the restore of that
control only and does not fail the resume. A readable channel that was
not written drops its cached value, and the next get reads the device.
A write-only channel keeps its cached value: a get returns that value, a
put is always sent, and the next resume can try the value again.

The callback cannot take mixer->lock: a get or put holds that lock
while it resumes the device, and the resume calls the callback in the
same thread. Take mixer->lock before the PM reference in the Audient
get and put, as the generic feature unit controls do. The lock then
covers a resume that an Audient get or put triggers. It does not cover
a runtime resume triggered without the lock, such as by a PCM open: a
put can then run during the restore, and the old value can replace the
new one on the device and in the cache. The generic controls have the
same race, so it needs a fix for all of them.

The callback sends nothing after a disconnect: another interface of the
device can still be bound and resume.

On the EVO4 only the mixer is cached. On the iD14 MkI the callbacks
write up to 13 write-only channels and each cached mixer crosspoint,
up to 56.

Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 69 ++++++++++++++++++++++++++++++++++++---
 1 file changed, 65 insertions(+), 4 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index de076f3833b17..4cfa67f10a40d 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -818,11 +818,15 @@ static int snd_ctl_audient_get(struct snd_kcontrol *kctl,
 
 	int i;
 
+	/*
+	 * Serializes the transfers and the cache between gets and puts.
+	 * Taken before the PM reference, as in the generic feature unit
+	 * controls, so that it also covers a resume that this call triggers.
+	 */
+	guard(mutex)(&mixer->lock);
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < nchan; i++) {
 		u32 buf = 0;
@@ -914,11 +918,15 @@ static int snd_ctl_audient_set(struct snd_kcontrol *kctl,
 		}
 	}
 
+	/*
+	 * Serializes the transfers and the cache between gets and puts.
+	 * Taken before the PM reference, as in the generic feature unit
+	 * controls, so that it also covers a resume that this call triggers.
+	 */
+	guard(mutex)(&mixer->lock);
 	CLASS(snd_usb_lock, pm)(mixer->chip);
 	if (pm.err < 0)
 		return pm.err;
-	/* serializes the transfers and the cache, also between gets */
-	guard(mutex)(&mixer->lock);
 
 	for (i = 0; i < hwchan; i++) {
 		u32 val;
@@ -994,6 +1002,58 @@ static int snd_ctl_audient_info(struct snd_kcontrol *kctl,
 }
 
 
+/*
+ * After a reset-resume the device may have lost its state. Send each
+ * cached value of the control again, as restore_mixer_value() does for the
+ * generic controls. Runs on every resume, runtime resume included.
+ *
+ * A failed write ends the restore of this control only and does not fail
+ * the resume. Drop the cached value of each readable channel not written, so
+ * that the next get reads the device. Keep the cached value of a write-only
+ * channel: a put is always sent, and the next resume can try it again.
+ *
+ * This cannot take mixer->lock: a get or put holds it while it resumes the
+ * device. As in the generic driver, a put can therefore run at the same time
+ * if a caller without the lock, such as a PCM open, triggers the resume. The
+ * old value can then replace the new one on the device and in the cache.
+ */
+static int snd_audient_resume(struct usb_mixer_elem_list *list)
+{
+	struct usb_mixer_elem_info *const elem = mixer_elem_list_to_info(list);
+	struct snd_kcontrol *const kctl = list->kctl;
+	const struct snd_audient_ctrl_type *const ctype
+						= snd_audient_kctl_type(kctl);
+	const unsigned int hwchan = snd_audient_kctl_hwchannels(kctl);
+	const u8 base = snd_audient_kctl_cidxoffs(kctl);
+	bool failed = false;
+	unsigned int i;
+
+	if (!(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE))
+		return 0;
+
+	/* no transfers after a partial disconnect */
+	if (list->mixer->disconnected)
+		return 0;
+
+	for (i = 0; i < hwchan; i++) {
+		const unsigned int cidx = base + i;
+
+		if (cidx >= MAX_CHANNELS || !test_bit(cidx, elem->cached))
+			continue;
+
+		if (!failed &&
+		    snd_audient_raw_set_one(elem, ctype, cidx,
+					    elem->cache_val[cidx], true) < 0)
+			failed = true;
+
+		if (failed &&
+		    !(ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN))
+			clear_bit(cidx, elem->cached);
+	}
+
+	return 0;
+}
+
 static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 			    const struct snd_audient_ctrl *ctrl)
 {
@@ -1027,6 +1087,7 @@ static int snd_audient_add_ctrl(struct usb_mixer_interface *mixer,
 	elem->head.mixer = mixer;
 	elem->channels = ctrl->channels;
 	elem->head.id = ctype->unit;
+	elem->head.resume = snd_audient_resume;
 	elem->control = ctype->sel;
 	elem->get_cur_broken = (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_CACHE)
 			&& (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN);
-- 
2.47.3

