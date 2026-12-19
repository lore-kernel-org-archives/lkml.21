Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797694712;
	b=g/0Q6u4ldAOsQWQ4X4B8fIdm3utOSAQl9Ncjm76yt/4E5A7P8vYvD1dJXbG+DcbbxGd8
	 MgOH9Razxlgo56TxoVR8rti8HsJDHmRBqpQOD5IIOfBAgFECdsg7AGLtf4y7y94drRpX0
	 tKw53+rgjsRe5zDL31Ql6ZJ/K8zR80wTAKrsIiNppeOf1IVcvaSceWus9i5SejC9bIJBD
	 dsiHJMdyYwrY5hizm8UJ31r7y/jwoHpK9fqnAM8Tm6bOozUwBx9zbMPYWLbzKBwLDMxMW
	 3dSlhHbdiIqo7ebGcNYV9UorT7tSF3AjJz909Cm5dwuhk5UXNHBmKNOt2ni2oI2LVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797694712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xT5vwytJ8krIwHRSIpVcfQMlkgVBvbYbblDweJAi1o0=;
	b=VsIzWUmIL0qhKBijesgCQ4+GzPgvxTyeDBXJR9I/koSBL7dhvnavRuzPHakBYcW6sOkE
	 /ioGkPOgNHWOxjNfQXwWwXvkHE40Ji8kvo3SFWL/DEiGifIniejggreuo0AHC2wDUWaZv
	 PeI+i2wvPZGWCG/tqI/X69Aa/ctnxmllTKzVGVESKUAo3itdiZHqNUA8Zu1n3TyUmi+xl
	 SJSJwQolM+GLBLvaFUjvge3LKs270HMqvgnCbYu3u+0atxGl4quZyDmFRbCqSpmOQESDs
	 addW2n0CRYVqnJjXAnqZx45VOXSuiJ9e8ACI5yRT00RDktqVmKYVj1UObCN0XUtYM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=MTZPeZdS;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC89606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC89606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=MTZPeZdS
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b931543721so1785981a91.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797694711; x=1798299511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xT5vwytJ8krIwHRSIpVcfQMlkgVBvbYbblDweJAi1o0=;
        b=MTZPeZdSl4he8LYmFkuul+srIfIde++X2wKoiHbubeuiCPbJ62WZVTvewk4cZvaNHX
         /kM2aCS0uywoOmU/B8NOedi2Dug9TkjPtGwPfhh4EyzNPrKILDUWc4onMIgvYeyfBevK
         HrWsgNDuuMkudK05oPBF475pR+56jJSekCV7CcoEK4fP66qcHKqBkUDelrRj3DdGIgg8
         jHHenLVlT8on1KpQAQBNkwfFi4wZAFouU47+36mNpAVpz+QYshXvWn+HrKoAl8C7Uwg0
         OTT4+PZ6ha52FerJBkYBFi0ABNpetpCIeFfiFmhpjk3aviqfo245ADWuQXHqi/efpUDk
         usHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797694711; x=1798299511;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xT5vwytJ8krIwHRSIpVcfQMlkgVBvbYbblDweJAi1o0=;
        b=RTOSOu03UWuU6AFETCKzJRtOhEbYE3ZLe3OI5y0ia9yooXOIrXk0gXADvScTjDkkgW
         jPhgxViCG+WYJ2Dj7YUGEu/Ih2brTrb743SV0CBN9ohdilH2aZDNx0lqlvSpSzW4dwB/
         1NoBO8qI/E7uRfTMTa5szpHAIQrt+0pfUH3Xo6bm/dlDq/kUT+lMfM5/Nk0FW+os8hd2
         AjJqnAHxpniBK+CWhBnu66et217zqWN28pLrnZkIM5QH4JvJBrmNCTrlIy2zkPOjsPBm
         RvzdCfVUV6smEDzPZKc5k70yQVHn3XbIFhKM8HMgKq8PT38ZifrYtPA4BDOYbeLGkzBb
         Jaug==
X-Forwarded-Encrypted: i=1; AL+hErFhSg0whSFsPe58vudVulW0/uUtywmDLSOyRAP9CyvgCriRgtdG//Pmg0xuJv5YcrB4otAJ+N0jKJJHPMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjpmWVa4q3fmHE7iPfn4HaDgfYZx7YQq8A9E7b8ZAPayZW6mde
	9OpseIYZtgGGdh5ehWOasOUrvak3q63xdGdNY8Jkodb7+IEdfdF2nySWArOQaXdzOo4=
X-Gm-Gg: AZFdTZeMdy0D6n4sN3tG1b7J2IWANK6efk/kRT6W/ubxsZJ06vxnyEF+7ED/mr6ETrf
	JFutp6K9i9jwaHdWooFod/IFWb/ykRSdiGPfzYqp3buBzDze6bdr37Q4Z6TZ0CdM59GS1CRXq76
	P+L9kUMbP315Q9HPkohlGDB6nKXRJPvOqwxivdKXBxt9eDjajr/RlTn54E5Yz+afCcPWMYcsuKH
	Hq5RvKW28bKRI5LE3I/sLPpz3HS2WnyUiB0f6fbEWAim2+ZQRU5nytx3L/BhtJzZ07nx+f0tU22
	o9CbcLsyln/VNpfnNdLCp8nYYPN+8XYhYW6ZPs52Nv93g8jg85NcVJlv1OKqrJn+YeHCJLdkrwo
	1mC1ZdMyXRtK7D/ys72M0DL7ncujNvgKwnqZ+6Sj4weA+KE02mZaSXSZK1T0petyrEfHsiJpvle
	pGKNe05f9TlL0k1LCJKiQgMoO1V9eBUkqi6bM06MmDTdfvCVTddUE81n9nY+FsX6ccdfFKrASb7
	YmeR1xVThjqwYxguaio/MWmXjeen5XEz1QvbmT9JnEHgZtonAdzcup0B24eTHluytZJq8ImZfZ4
	QP8g8Rt4tI/jkb/XUGNf5t7H9xld01i014talLCedbNEqnQFzmeHuTs2oleQHMM+O8NSHTzsJ1g
	IyLTk+vxfftWYNdAugy8YKpopi71Db0HIyaPZgzLwcCrWs40Odfew86cJhAIrW/naksxbPAz4wl
	ncrqHZUkOsCHaXsMY=
X-Received: by 2002:a17:90b:4485:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b9b3af6ceamr1641572a91.29.1797694711037;
        Sat, 19 Dec 2026 07:38:31 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-6d56-c0c9-4f18-45ac.sta.dodo.net.au. [2403:4800:34cf:9200:6d56:c0c9:4f18:45ac])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm1512881b3a.7.2026.12.19.07.38.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:38:30 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Dave Airlie <airlied@redhat.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 1/2] drm/ast: Do not use a slower mode-table entry than the display mode
Date: Sun, 20 Dec 2026 02:38:14 +1100
Message-ID: <20261219153815.78015-2-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261219153815.78015-1-8@tle.id.au>
References: <20261219153815.78015-1-8@tle.id.au>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CRTC is programmed from the VBIOS mode tables. For a display mode,
ast_vbios_find_mode() returns the entry of the mode's resolution with
the highest refresh rate that does not exceed the mode's refresh rate.
A mode with a refresh rate above all entries, or in between two of
them, is therefore accepted and then displayed with the timings of a
slower entry.

A monitor's 1920x1080 mode at 120 Hz passes mode_valid and is displayed
at 60 Hz, while userspace assumes 120 Hz. In the same way, 640x480 at
67 Hz from the established timings is displayed at 60 Hz. On a 4K
monitor, the 120 Hz mode even comes first in the connector's mode list.

Only return an entry with the mode's refresh rate. Allow for a
difference of 1 Hz, as some entries are 1 Hz below the refresh rate
that DRM calculates for the same mode. That's the 72 Hz entry for
640x480 at 73 Hz and the 84 Hz entries for modes at 85 Hz. Modes
without such an entry now fail the CRTC's mode_valid and no longer
show up in the connector's mode list.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_vbios.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/ast/ast_vbios.c b/drivers/gpu/drm/ast/ast_vbios.c
index 0953e6dd3..36c53b3d7 100644
--- a/drivers/gpu/drm/ast/ast_vbios.c
+++ b/drivers/gpu/drm/ast/ast_vbios.c
@@ -237,5 +237,16 @@ const struct ast_vbios_enhtable *ast_vbios_find_mode(const struct ast_device *as
 			best_vmode = vmode;
 	}
 
+	/*
+	 * The CRTC gets programmed with the timings of the table entry. Don't
+	 * return an entry that is slower than the display mode. The mode would
+	 * be displayed at a lower refresh rate than the one that userspace
+	 * selected. Entries can be 1 Hz below the refresh rate that DRM
+	 * calculates for the same mode, such as 72 Hz for 73 Hz or 84 Hz for
+	 * 85 Hz.
+	 */
+	if (best_vmode && refresh_rate > best_vmode->refresh_rate + 1)
+		return NULL;
+
 	return best_vmode;
 }
-- 
2.56.1

