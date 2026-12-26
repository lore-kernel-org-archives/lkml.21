Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278217;
	b=WKzHuZy3HntRNVRkhXXNM9QPS4Bu4n0w2qiZkg1ELXshwAo+i2StszPluObh80HKb6kS
	 PWNFyI9HNRmnkFpvjgymhnuHModa47nttiWe7BwEGIXN1VcnkzC4C2NH8T6rO9yeUD3xO
	 4p8RPWpjLvnxlbEHuLz9ttARN4hhavnLgEL08bEc76btvUZ3XYfFhE7Yii1Hsmr4/FxpW
	 2wpP0arraWum11g9r4OCEus+HlT8KEG1vsZfspfcVl6riGMikxBZxmafcchvbwwZUxDzU
	 U5k9RDBh8pV2EVl5RtGUfaUnFw+bjrGDo+r4qQNFRvm/PrUMXbZY9USJ+/3S9j7QHVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
	b=qiNDg3GdgGcVjXOA35S3eOiepwWwzeBfWaZwQ9OuLvBx6LPzm465EA7oTcuvAkPu2Nmd
	 yD3eUBvQeUGXxVAeUIotzHAIJ8EP+gdnHdUrx1sxv7Jl2zDi+A1d5DaNKQ6/pG0atLT6H
	 Hp536Xa1/dvLdVKhDj9rzdb7uRS8UqSMPDgDrHAuaQQdtqF4YnwoWu8ot1C1MBMPVf2Cn
	 X16PDza7cbdrFFvOs5K7qrah8uWCmppLb1u6W0zKnUqWI0rq2DDhhgQWc5/pv5JgGLwuF
	 wnEcWiWBqW6zvtvmfZYM/xIfN+eFw2K3w2Q1hXOx2cM4cdJNH/0MnpQxpbvebpjlhfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bo9up7nK;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83E5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bo9up7nK
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2138833f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278215; x=1798883015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
        b=bo9up7nKyeWK+fvbV716vptRTp9vv40qkg/2ipu5cvC42y4OKYRgGc3mv2/zlda3Im
         lEI54N607E5M69tCe/a6CG9qgJV8Gx/fmNIFB6tEU0/z+PsBHD0JO5m5QZucOY01b4cl
         MYDEsPTvLKOcoRRtt2rrCqLdYHu5EqP/Bzb0WghgqZB16qz+noqm4A3+jAxlEf53VpIM
         kSDhAy6yJ4hs9DMN2LvXMh0icipBBb54xRYBJT2ch7XyRFMolY8ySLRmdvpfA4xvvVXb
         tIxaVbhJC8sAlQGO1P3Cu/2yOh8xSSupBK1oIYc5CxrNsUV857HpiXY2F7aIGWzd6I/U
         x/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278215; x=1798883015;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=L/7Qsj+nYClA+cvlbdP69XyMMEsJBhJv4QW+hLKJUik=;
        b=mFuHUvEQ0sYKEApO/AQdWvOTRUgfLVDI2Ov3dKeFtLWWKh6nn1HZZ2IbIZEbxktSgh
         A9rVgDlJAcAxE1wVxH5T86kEe8Dn2k8bNAVsJ83RVPRpF+nIrmL9o09kOuNORwfcZixn
         oB7r8bspDPaxgjgQpGxRPlfC+Pgi1NJ+P4WewMY9/0ty/qMTVUWooXrXWkLKFdwdrw3T
         k+tGVXm7rfz3Am2NWWEWDO8Bj1akVbTZ2s/Qizmhxsoqt+jCXB7iBjwo28RSVjwvOvOL
         QL5W7lhFvhcAAxyXhjl8+KaD8zUSP6YL4eM728YkaGt0SyI0VKN3m2U0xfbjTmb7/2WT
         ug6Q==
X-Forwarded-Encrypted: i=1; AL+hErHtIfxSS3DetXJkG0qqNm6H0NgmBY3VnLPMwENqFNUzbQx37M8MQHeDMV9EHmtoOdqCkKMWyFQgYuUIEEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLUCg6bGmBNQSnaAdfSSXol4rA/LRyuzL2Eq7rD3nNOUSqhBX1
	Inw3gS6x5Mug2TkQKyeolTyewXxUKtPFR7DHJkpIlMaymIveKNjLFA2k
X-Gm-Gg: AZFdTZeHjmY1q1MvuYV160NCfAxiBiV+e33n9Ij3Yof78ruEWiM0/JiwLUfnVbdKW1H
	9G1QH7T9jjFiFeLk/Z7ODucdumz9a/ev8UJ/RQfZkhU6hcadrYeTCX+2+lMeSS3YdmikA+mZbk+
	L8do8qcsZSEbCqgC7RLXEiugbUeqm/xcUTIrmfz21mZpGlDZlMLjTP2U6syf2aZbv29IQvUiluR
	SCEs0lMwIlXt9fjuAZoDPTumwpnEcdz3jQIQJ/1WmKmj2ph7NhHUrq4xY9F6AeV5xvaWORax8kX
	tpFea2nqZ7R60XMRc37mmjNykUUCHU/L+8zs17Gucn9GrMc9Fs/OzZxoHduLNUrIGFekcaQqeDN
	OWSyqAo3Pqbs9JbVbK6X7N3Pd50gM3hBgXG/lLubZfBeyw/f/ChRhqEceEqF+TnvEksgHMGZhYW
	dij9/tOkaQkPm3W/nq30o4OGEiHlU6HcUIWKsm3yolZtSStSlgVurymm67hVv93nWbecuEHE/d/
	FeYAuka/dMlR20hKlaHaOvExTDeGtrFuVpZrcNYxZMzjY3rRLzYfejZeovO8cYet35bkqKBRhuU
	Zyb/FWqxZlIt9un1nAEWLnQgFnJkU1s6uGqZElGui8kIaGhu2JHISWTN
X-Received: by 2002:a05:6000:2083:b0:4f1:4658:d8bd with SMTP id ffacd0b85a97d-4f14658d9c9mr16206498f8f.11.1798278213008;
        Sat, 26 Dec 2026 01:43:33 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:4f1c:a611:9eb5:e47a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm22884321f8f.45.2026.12.26.01.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:43:32 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Shahar Shitrit <shshitrit@nvidia.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowang@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 2/2] virtio_pci: Access the admin virtqueue only under its lock
Date: Sat, 26 Dec 2026 10:39:46 +0100
Message-ID: <20261226094329.1977541-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222153907.3967572-3-shshitrit@nvidia.com>
References: <20261222153907.3967572-1-shshitrit@nvidia.com> <20261222153907.3967572-3-shshitrit@nvidia.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Shahar,

I've taken a look at this patch series and after careful analysis, the
locking and handling of admin_vq.info seem correct.

I have only one observation: virtqueue_detach_unused_buf() is now
called with admin_vq.lock, but other functions like virtqueue_reset()
and virtqueue_resize() reach it through virtqueue_disable_and_recycle()
without admin_vq.lock.

That is fine for now as these functions are not applicable to the admin
virtqueue. However, it's worth keeping in mind if someone later wants
to add admin virtqueue reset or resize support (e.g. for live migration
or error recovery), especially as virtqueue reset and resize require
synchronization with other virtqueue operations themselves.

I'll leave it up to you whether this should be left in form of a short
comment or some other documentation.

Regards,
Stjepan
