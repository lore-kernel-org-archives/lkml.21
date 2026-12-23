Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049022;
	b=zT6SVQ5whBDnR7Pi4DGUyxb8KUjNG0kjYCMyKiZDSXpOfpJC5dPrbn5pFFEH2n/McRv0
	 ucWVvAIar01slSDCmISpZjYzwR57bWZ7iph/fGwt2HDItFamoL2fdSd31M/ZvyW2tQP1V
	 NFuA9d/OIpAhTLZV3dpUkNbDtXw2q9HhRsLW7L0GWBzt2quBj5z2QaEFDF1DvactOS0q1
	 yN6em9f+SyZDwreVSjgsFCEuBZlvBXyRsnEpbfDwbO0GbennGERpqXXsRD8f6a1ZKEgmt
	 VIaD8kN12xU5dFbq0tvryVzULGSGEmj7e0DRPirNXTTKlB/FcdbzgDLseE4OKjEwObA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
	b=qnLqttk22YyMZ6uCfiKKh9PWaS9lh7Wb2an7gxzUR1/VQ9AoIi0662Ses/gRC/3YxD2z
	 cF9hVhAMp2ZjsqaF74ZqDWD4RxKmBwyXRs5gyJIjx3yaxyZ1gM9kC+7dZd6mHWcf0v7X8
	 aKCoddmIJ1f0h42jWbWBc5449v6w5EisQxAPVEplDRb2KrmcMdOVS3g/SMH1CbdimvMQg
	 o4eSucgo5/kwY09DUBE3WRGORM9dWinGex13GMIL5nxwlfF2mgg0lRSe9s/bNVGoZ3Wv5
	 4uatV4yn6IilSVvObPirRWibnULzDrT8lY8Es2oOm7VDHV9CfOBpXz9Kr23JU8PxXMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rh/kg5nt";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DCD606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DCD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rh/kg5nt
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa7b71a17so1733974f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049021; x=1798653821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
        b=Rh/kg5ntHVVumZuDkSpqYroAVXPe0OicQFBNnvK3jomN7HQJKPfHXXRUwM3XQJF+KZ
         fkJnUIEDempcYECMV7fK9+WVwNpQ+20T/KxXA3idgz1UWXhsraOizmFq6AW8SnREsnKn
         S84eybJAp05ihDjfVs3EzAVljnOydjd/IYJKZ9DfnxNIEzMTomb6p5jgfCZnDg+6Z75w
         EqU8qZnw33c/Ctyw8jd45OMkjFVN2k8Yq5lTd9Ad30FG+KjbUOKv4OdJppZqXSccbk8J
         wyAd7vbGhGIbN6S2wQPQEiZLOj9vn9QW/Fxyn6PAaQ3gPu+/pAqN9YN0krUfE64W1cPT
         fDAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049021; x=1798653821;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fCr1ulEPIEOcr2WuUXAITj8vqn7ZpqTKy5p5qEh5FFM=;
        b=Q0H785gxbKvVKbulnZa3r44o5lehIhG/ssNFpF9xjIrbT6+lNyAxY0spx7UNTVPTHE
         +dCZPthC/CDOb04xmM1oF54Kq4pcBToX7ryjhTWaMD5BYoUfpTGoigw+RbJD6aiZgdik
         db7bDsN8/Q4zacs8hpmoBA8uLzaX+KXh9CxPrGFOC2SFJvGV/7lN7lhpBWYiKfnFZ2Er
         sCx5oN0LLaD1nFvP8gVPMjcTTdMBC51T/Mt+8D+PDVWGqSeW6RFTXrb2vl2TpA2jUBms
         IIGvECOAPq7Y8AWCKzFUx7sWjOBrqZQA8prsm594/ieP3yygjJozFYErWCSAtFxF8Cu0
         L3Yw==
X-Forwarded-Encrypted: i=1; AL+hErGxZAZUAWfx+5pM8kD3lmIClVy7BL7B+swAinGBwFmeeOh0JBuwcK5fE168DtZuftMdoHJWYI0fS9A15eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYFNc5UWEaD9it7fznxg+TB+K3TZuk2xJZzuMQgG3Ccg1Nbxpe
	ddd8CMIFJe53bMqWM+vwvOv7AIHJNjiHU6hAvyDpMjnPIbB10vho7lDz
X-Gm-Gg: AZFdTZfgO/kS2gRZS/lkPvZr9jxOIOGtsjYX61tlzE/qFqRiUyhFFVizzRVs5tz3F8H
	Iqn878zwTP11R+MXbAzZVWLwmcxP8QkGFhzbFtEpNrUg52H4sHmDhoMD+tElrda06gZF1Jlg11A
	qYxB2VXo4k6I8xAh+PqJgcl7MpFGOG8GBF0fzGfj1Eb27qFY4kOIrWRLTrvQFrmITnWm25hJWgs
	S+DIXIxASwjons2w8A/DHyMxPkN0x61+u3bRYf7vOkS8CnDWi4B/CYu0C1djvtVlNEjTtXkxJH5
	9N5AIkq0ioeKSPRoPwVLSj7t/OTuQAdbEvq6DskJR7l0CUdLxgTyYZ7Yimb0/SR6g8HdkpV0YHQ
	jiC3+Vcf2UvwnCB/38RGDr7+03j8gphTOi7TmRrcvn35u2YFIml5/8elYYacYDvxW+U8MZaTiNC
	FzedNH6KoambL6bshY2ub9XR5GOvwx6Y4cbXoJ8LMvi9QYHmPm2yHCfsXZTxEO4Dn1gGS6KizHK
	bGKDUVFvG/R/1g+CbUCRblcGd9bsf9vcmVzvGgbviS9tf0I79DhUJl38ygJsW1/GLQEBvrR3mQ1
	i/bR4mtezPz6zFCfUmQkoTxMZ953Fi5npZnhd1onuaL/ZEeZ2mt+cTrw
X-Received: by 2002:a05:6000:184b:b0:4e4:65d0:8e3 with SMTP id ffacd0b85a97d-4f00e1d8546mr12633072f8f.49.1798049020457;
        Wed, 23 Dec 2026 10:03:40 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:36f3:fd9b:9d6a:37c7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm32273235f8f.23.2026.12.23.10.03.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:03:39 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Hyokyung Kim <pulpannie@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Shahar Shitrit <shshitrit@nvidia.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] virtio-pci: validate admin virtqueue range
Date: Wed, 23 Dec 2026 19:03:19 +0100
Message-ID: <20261223180321.1165935-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215065235.2180912-1-pulpannie@gmail.com>
References: <20261208165511.16525-1-pulpannie@gmail.com> <20261215065235.2180912-1-pulpannie@gmail.com> <20261220093650.152083-1-stjepan.poljak@gmail.com>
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

Hi Hyokyung,

Following up on my previous review. Shahar Shitrit (Cc'd) just posted a
series [1] that fixes an admin vq use-after-free by adding locking
around admin_vq.info. His patch 1/2 NULLs admin_vq.info under
admin_vq.lock in vp_del_vqs() during teardown.

This makes the check in your vp_del_vq() redundant:

	/* drivers/virtio/virtio_pci_common.c (your v2) */
	if (info == vp_dev->admin_vq.info)
		vp_dev->admin_vq.info = NULL;

So, you might consider dropping the vp_del_vq() hunk in v3 and letting
his locked version handle the pointer cleanup. I have considered both
approaches, but with locking fixes, Shahar's approach to keep it out of
vp_del_vq() and called only when deleting admin virtqueues under a lock
works better.

Your validation logic (vp_check_avq_index(), range checks in
vp_avq_index()) is independent and still needed - that's a different
problem (device-provided config validation vs runtime race).

Just wanted to make sure you're aware of each other's work and aligned.

[1] https://lore.kernel.org/virtualization/20261222153907.3967572-1-shshitrit@nvidia.com/

Thanks,
Stjepan
