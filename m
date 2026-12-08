Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756841;
	b=xfAadfjnHHP1jcs4gFHDkl6YciDE9lUnW67+En0xuW5Xd3NymuUae2NDimk/qnxHULv1
	 bFXWAxr6eecj+4fknpqYJyw1HS7bbY48LSiwBn2CX3SoI/fGAzLCp2tUEg30JmsC6SuTY
	 5yaalOoUGZjMcjL053kLuMAKbEdMPE7fUqe5SbD9gNLDe7h3aGoIX7o9zv9EpFEUlkKD2
	 XRGmAiQ1+MhpcEDmmL9qp34YEu2vtaXyAV9McfqGgEuft0+4U0671kXdE5lIfyjgiqPd5
	 ZElW/EwNtNXauemJ6Uszy9t5dufkHwfUmUXcUSXiXqtCc8+AZ8oZuodCzEySbwSqaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
	b=F1e1m5HdVrhMhKVpl9tQ+2vp+Xo7YPHcyLTfV/zs/eEKziqY0jREefhvVhEnBLXRqVGu
	 yzn/GCsmleZojLy6XhCAyjsATGUcXcnpJVHjKKTONMqx6eUW8Q0PNyN74a7wj/tBvYfyI
	 e52ySapi9RtCmI/tHkNwWEs3Mi8tDUXT43uZXPd1xfnqTgRjjMw4QJZtqX1XG2m5GCO2v
	 Pt5KawTtULAkjR8gi155/Bq3JFiOF5uieuA3EFzjWfcDT8ikiuG9o4U+8qMqSEX3wWRHy
	 8GtNiuBsXwmF56tkR7/chw0LW2eP2Q+wRW/eH2Gl5vFyVMvSy5A7SC7JEZ33+A22uTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594AA606A6A6
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594AA606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7cp6nIg
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5572edd73cso9085466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756840; x=1797361640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=w7cp6nIg3wi5GYu/kXww2AjM99c65a4Mhv9LDmZ5YnO+YFoexTCx28nAd9eSaujN3y
         h0jb4xuw+FgT9i7TeELpEp9cVqJH7z9U8esA+rmXmuMQbbuMVrKwnqkOj5Pfccv8FWMa
         pU0PfKtkfBW94P4x1Fxv4ocPS7u+zSOldE1NpT7/qgPMbQPczeiXvv8gJpja/BJ799cY
         zUFWR8K2vI3F4Kpey58cYB73SwlcmAnN+UfFHYL6VVcHtfJcbXYwXGp+8csQ9CYj+Pef
         5mBYfC5gMLSPq0952eng+jziOaLEI6CCCXJxUsJCAPlq3kXy8mc+zvx3TdnENBeR9/4K
         nKlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756840; x=1797361640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmM3zxZRdkKk3Y9hn7wZ5D/I/i1ox4pySuyj3dcq/l8=;
        b=bgxTiwwCuC13bRCSonVf81S8vHCgCVqcylIOkqAiuCHKJ987nkHLX55yMA4bGIw3qd
         K3HikojXPz6kL4WF9M6iBFlqVjYCcJa5Zwr1wqT5Gcl8PqQQ4WKxRcZ7CPwB4wkFU0Cj
         9LjkE8wOoJZwoxrEvPTlG/vqkUmW6BZVeDYt2TYmscWoaiXiP5sJVcPQ1MgyMleuFh4K
         Oa9e76zHHvLjTSmk/+y7BWt18EICxWpqrd6NhrLG8VaqoXNxWSjPwSAlebjubxK129TK
         77AaiMMuJg0M8+0nsKgYszyWDHGfFN3hqHKrmYu9wojQk+FLW+hic0APNl4SIw3K25tn
         AQMQ==
X-Gm-Message-State: APuU4Z+hadsECHyh1u1s8y2Z6pFWF0nAV9pjwRR0YFWW6vIjTorSUfxX
	SQltL3mX6aFI9WzWOlYUb1oi2arpHV1IEjupOLyERCq50FDcIpZ7zqKY
X-Gm-Gg: AZFdTZdQOrpDbAzZ1ZbFJHLGzfOBeVb7BrytwBdxadlnixfTd2YnT+ATSQmYKucToT/
	Nn2K7H0pqijbW/yMFKkGEtaXAMarQzaW0GIk0da+t4jYySxZOoGp0qIlBW6Chl4Te07yIGo8Sa+
	urqS1j0/u603YE7Nokvqyu85Y1EFMK3f0YCbekrXf/f+up8BHx+gQmpf9wB1oQsJAxUrDBpPTTG
	9ROdcHY9b8QhDsfL5k4pc6uacG97vs69gX4y09qBY/n4VOQ/JhyAMjL7veUfY8kSJG4+fR/1i0G
	xDpPbA9xOzvZIZas4rGkJp6HFhAM/wHg1YFzBMl1d9DpsY3nz6I3SytNYkB+LwA9USGSMQXHIJd
	Qbwdz9lBiQx0f5h/N4a71eGsHCPcItHvZk8ZklYSqXfZ4axXHl4GBQO4+j5yyohy1j8+ORlUaUW
	Nt1RP8RR0Z0emlzTziu+gtmcTgC1xD6XK8Cx2xi0BYOei00x284uabpHsIBzYrlrlvuzQQTkdNs
	RlYgufIRkOHBVr8Hg9tJxqAyNTlWgqJlR1RtKR2aIGYBLzBV81tkLw0Ki6xi3wUzQJ9GyiDEzUy
	91TcsAPl1BWnUjF+J0nJ/lVsLxBzZB5ePH80qtZylXJpmpeg2jIJ6kIHeAbQAR7sgYGnWx6TUfh
	VjFhkIaOPDA==
X-Received: by 2002:a17:906:d1c1:b0:c50:475d:980e with SMTP id a640c23a62f3a-c55965a3758mr25154766b.38.1796756839608;
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:19 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 08/16] media: tegra-video: vi: Fallback to first supported format in try_format
Date: Tue,  8 Dec 2026 21:06:37 +0200
Message-ID: <20261208190645.69219-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

When __tegra_channel_try_format() does not find a matching format for the
requested pixelformat, it falls back to chan->format.pixelformat. If that
channel format is also unsupported, fmtinfo remains NULL and later
dereferences in the function can fail.

Check whether chan->format.pixelformat resolves to a valid format first.
If it does, keep it and its colorspace; otherwise, pick the first set bit
from tpg_fmts_bitmap (or fmts_bitmap when CONFIG_VIDEO_TEGRA_TPG is
disabled), set V4L2_COLORSPACE_SRGB, and resolve fmtinfo from that format
index, returning -EINVAL if no supported format bit is set.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index ec4729ff3159a..b8fd5e3633c41 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -409,13 +409,28 @@ static int __tegra_channel_try_format(struct tegra_vi_channel *chan,
 		return PTR_ERR(sd_state);
 	/*
 	 * Retrieve the format information and if requested format isn't
-	 * supported, keep the current format.
+	 * supported, keep the current format. If current format is not
+	 * supported either, fallback to the first supported format.
 	 */
 	fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
 	if (!fmtinfo) {
 		pix->pixelformat = chan->format.pixelformat;
 		pix->colorspace = chan->format.colorspace;
-		fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		fmtinfo = tegra_get_format_by_fourcc(chan, chan->format.pixelformat);
+		if (!fmtinfo) {
+			unsigned long *fmts_bitmap = chan->tpg_fmts_bitmap;
+			unsigned int index;
+
+			if (!IS_ENABLED(CONFIG_VIDEO_TEGRA_TPG))
+				fmts_bitmap = chan->fmts_bitmap;
+
+			index = find_first_bit(fmts_bitmap, MAX_FORMAT_NUM);
+			if (index >= MAX_FORMAT_NUM)
+				return -EINVAL;
+
+			pix->pixelformat = tegra_get_format_fourcc_by_idx(chan->vi, index);
+			fmtinfo = tegra_get_format_by_fourcc(chan, pix->pixelformat);
+		}
 	}
 
 	pix->field = V4L2_FIELD_NONE;
-- 
2.53.0

