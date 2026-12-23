Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030895;
	b=hIifk2FCAsuU4iBbYTHzD3Zt/OTh8MaNEgMCgdacPaZJ0oH1OrUUiK+u6YoF3Tcfwao7
	 Jpb0zrxq/AigMKsso/MMXYrBzO5XGZKYDsMio8itJ1Tj9w5cjML3WnMaOxt5++9k6xiva
	 rIYVAjPWYnJiCH/ddnKN5Zfh893svTScDELgoST2Ow9MM1DipuQlds+zwU4SNpR34JZRm
	 dd0uaZhozjzCjgqdhKX8YqMeNVgdyWbYQyQ6nHDCLvkJFT/oV2UkEZsS1K7+zt8wdgI8E
	 oK7uQbsudA+6wvMS3IXwFl5jc8XiXE9HHnlGn8ZZykNYEVg3oQaNN0L98zYJmvgChJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
	b=C/IsuxlWj88/PHoywinf5KWXcDIlRQwVfNuKG34CAMOjS924mD4LcUlClMSUg75ul9gM
	 TYk91A/A3Rb97qeW1bgdd0v0bIFoW14AJ01PQOnXzSSo6luhp+kUOQ/o9WD8IB8vOT7+L
	 DxzBQW5DgBkZqmokmR5zxHdwnBcFBM1nJLitkn+dSejoIaPfn5HyqohZFOK/mc+JkFxAA
	 JycpE/RSYpCB3AGGS1RJVUW5GechHEo2cSb6gYfsBr22MvhmMiMCe7XLyd4cpUDCBYeFK
	 bZ3WEjUlUhXPBxdYH0czxC9xxKIpyv7xxoTTUuR82InO1B3TWlV3dOnNR7HXx6oZdaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB93606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=YV5T54pE
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566b9e2899so297317066b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798030893; x=1798635693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=YV5T54pEPQCBDMOwYLNwbx8n5WQHCkRDiZY9/9XTEZFgXgZL0Ctlqe8QqFP1jJ4ciN
         r23acGuYUjJ5qdusFrbN4pOVETgriivM7e3ETsPSmhItCRevGRBHknfvEk4AB7XX2EPf
         yR+654BxBZTp1kFAvNCfmb+SQpiOAnylwYQqcfat5yvH00WR+w/99eHiY6qn+GbFeO7u
         ovlD8rjfgV9WIA4K7+EmGuXE6rLyghkMPmgusNJ+DyHDYIUbu6UOjM3ZFmdRXnJHtCbG
         is2WI6fuXUWIX8SNu7TmK4bPbQwGNi50rJrAGP/hOECeDXx/kWx4lYB6FT5Eo+1P8IzI
         4K3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030893; x=1798635693;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KsDhx65yxg2yDTqYlvQ0kEM9g8I6xEw16crboBxS4P0=;
        b=QrCjYbSFEb5KsuHONms9GBPd99dh1wJb9qPkT0fPeegbrMNJnLuzVJFxace0/gMl5s
         lLRMhvSlnwS3Q/3AYj7ABzLZ61U/EKmve5F8LV4HhTpf2iBuqw8DcpYskiwCcznjpVCO
         balGFJ+/P3NBkPJm2MujwuaUnO44BxK6yK+yJpMa9sMlxjwhq+pyn2MNPsQqCUhCHLWo
         86sveo7EsHSdmYpHYkE/wCz6EATsDBW2TZHJ+ds1DZXXJsfzXeMyY54jehEzK6SV7mNe
         bjOEKkvv1ANv5lYurjsEa8DSrjE3QMPo+dG45R3yWkE9NCkSOTQL9HSE9CW23AVE9H6u
         mCHQ==
X-Forwarded-Encrypted: i=1; AL+hErEK96+dMsTwLwAWmMVSDVvBPInDHF13fuK8gTeuVCCs+CCYMkKs/w3Be0+BaPs+DkYL8JQCqJypk5MW8j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpYfx0Uh11X2G8fe7uch8o7whTWLHD2HwHk32KUXeNozRfGU92
	TiB6Rmd8fAt5wfDwSZrmtiZspUTibTUtjowfGh4d0yQqCPF/K/kscQvkFkMHO5kiGA==
X-Gm-Gg: AZFdTZcWEimk9zUcwOR1MPPbsMmPGTVI0Ea+NJoU5HuxFrUXQAUEX32sXqH/6I/Qgee
	WCyO8UKTHTHEydjT6SrtsVct5d392p3zT5NXILkWssnlRc9S0UoweYwXlWKHG71C8ZAMdl1Yv51
	Fjo5vIFKy/Qn5kvxUisztL+GM8WN1Q5jPywY9rAJpoFr1c2Zb/EsBg4NHvpNXYKoQCJe0nfNtXo
	0qXCe6M5RcBTyuc1qD/v31ggA+Y5MF2g+tuem0NFcCrmhVCX1RoQGUAmyu7jCD579NGLw1Rj/zc
	nbRu+1idC0dMaWuflSglSHWZcCP1Erc1ZsA7lb9ZzQ3dVGNv5vbeGbONZwfErbnWumNi8/7HCGX
	eeDv/K6QDQ/UCczaqX+J9o2QnCg0njHy55ymyv711v5qaF+Fmon8eol3F2kIngp4OuHbngjJivs
	FmizBYctXtVqWQ0Lfcf98iLXo/2TqWlK7RueuXHIg8vwF7gKC4N0hGk7a/WSvwPc8h+W9vxnuPq
	Hd4ZjzGAaMm1VmrWmSmbCzBS70su0FHTy80B7Sm+vnDXFs3BO1FpptREUWYbD4qJe6mCubfMiJM
	rGQaQY7FyTU+nUZrG4tWpOaIWmYlg5gkH23vzxI4qoIUedrJZ+0cILEtaZMMwMhrFqUFe/02qM4
	qdiETOWRU/rOWpw54C19EWsEjLy9tyZJaK2k3pHpBT9gkQ91AYQCk+PPnD2T99+Y5cU/+36er5H
	QsX16EzQeE6o6YMbL0Wl+vrNbEoeYjuCOPOa6cRXI1tvREjaqukkTGXlQZTmUDNrphEli80B/3m
	7TTxztg6J/GXVtt83tZZmCOj5e+vjOAV5rMxy//9HTkkKMgCCPbbKqya+NA2WuWzM1ugYtCXYjH
	Uu4EVzqqG/Ka20IhTUKaNCQSTWFxvou/Ww==
X-Received: by 2002:a17:907:8690:b0:c3f:84aa:af0d with SMTP id a640c23a62f3a-c59ea818b89mr402068966b.18.1798030893253;
        Wed, 23 Dec 2026 05:01:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cc84csm325443666b.27.2026.12.23.05.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:01:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: varadarajan.narayanan@oss.qualcomm.com
Cc: andersson@kernel.org,
	konradybcio@kernel.org,
	mathieu.poirier@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	manikanta.mylavarapu@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	vignesh.viswanathan@oss.qualcomm.com,
	gokul.sriram.p@oss.qualcomm.com,
	george.moussalem@outlook.com,
	dmitry.baryshkov@oss.qualcomm.com
Subject: Re: [PATCH v14 3/9] remoteproc: qcom: add hexagon based WCSS secure PIL driver
Date: Wed, 23 Dec 2026 14:01:31 +0100
Message-ID: <20261223130131.314891-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
References: <20260803-rproc-v14-0-a1f87b0b0ad2@oss.qualcomm.com> <20260803-rproc-v14-3-a1f87b0b0ad2@oss.qualcomm.com>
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

On Mon, Aug 03, 2026 at 04:16:09PM +0530, Varadarajan Narayanan wrote:
> +	if (!segment->io_ptr)
> +		segment->io_ptr = ioremap_wc(segment->da, segment->size);
[ ... ]
> +	if (offset + size <= segment->size) {
> +		memcpy_fromio(dest, segment->io_ptr + offset, size);
> +	} else {
> +		iounmap(segment->io_ptr);
> +		segment->io_ptr = NULL;
> +	}

The remoteproc core never asks for more than the segment holds, so the
else branch does not run and every dump leaks one mapping per segment.
When ioremap_wc() fails, dest goes into the dump unwritten. Mapping
each chunk on its own fixes both, and io_ptr can go away:

	void __iomem *ptr = ioremap_wc(segment->da + offset, size);

	if (!ptr) {
		memset(dest, 0xff, size);
		return;
	}
	memcpy_fromio(dest, ptr, size);
	iounmap(ptr);

> +	const struct wcss_data *desc = of_device_get_match_data(&pdev->dev);

This is NULL for a device bound through driver_override whose node has
a firmware-name but none of the compatibles, and desc->ss_name then
oopses. Returning -EINVAL for !desc avoids that.

> +	ret = devm_rproc_add(&pdev->dev, rproc);
[ ... ]
> +	qcom_remove_ssr_subdev(rproc, &wcss->ssr_subdev);
> +	qcom_remove_glink_subdev(rproc, &wcss->glink_subdev);

rproc_del() runs from devres, after wcss_sec_remove() took both
subdevices off the list. Its shutdown then stops neither of them: the
glink edge stays registered and the SSR notifiers are not called.
rproc_add() here and rproc_del() as the first call in wcss_sec_remove()
fix it, as in qcom_q6v5_pas.c.

Julius
