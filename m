Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324677;
	b=3xvZYbwW+zFzmVU+ksqTOneQRypOx3lvB3P3AREK6sCPnR3bAMYNoPSR6Gb7N9I6wIjc
	 URa+H1FsJ74B81TnE7ZAO9Z8wnfb3GkcxnbNVtivleJOLRT2GWyHUYnxM3cIylWBjeNJC
	 adeyxtLR+aipx16pP/Vd10qOApkaTLAWFZzYbXwktDJmrgrFiNpa031mkwPRokdxfDFRm
	 f3vN9UBN2rr9+4nSTVQrodWQ3uFZ43vbqINlrE0jSFMylK2p+cYTTusKCtO/G1KlKb769
	 apA0k7iOZEMBhmaFZkSs6A5aJb8oOjZz08yOEzh8sl/u61aj74IymQFMdT6UXyzYy2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
	b=pEBy075xCjZ7BbmbPxhh+URxzwNDJJjFvQvr59BrL9I9Bc01NiXueJFbT4BTyvIjsbrV
	 oPsTJeDmu/zMbGk6j5nCEW7bGXpEw2CwZG1E6zi8UGgwiUdtTLatXsgXALRfXUAiHwTp2
	 m7tU+CEW/2/dw1Uj/nrJqE9a+S/fOV7IiuycY8zbCTh+w2yHPCL7acHcHW8WdbooazqkO
	 aXrIItKpETdHhgwvI0Et79OMmUh8fPAC6X+2/ORKhxc+PBOz9XiNOSQ3xA8ImauNZBq0j
	 P4u2IMQu3OmqpP2pjbE91Ueyn43DSwpOA93nhaFAEaP/EEN2086lGmgfndLh1iJduyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPzZAFfw;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B3DC606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:04:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B3DC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bPzZAFfw
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8d2d4cdb478so100581b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324676; x=1796929476; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=bPzZAFfwCpUVvSkt7MclRFibV0lP1JXV+n56nqv8d9I2CvfX/ygtrJvs64nallEnM5
         DwEuyNSB5sp9gslvQVp43+Zi7byqOZIiUKCT4k0jzbmkA1FeVZyqHf06rbNfCC7KOe4j
         uXyRd3ObzfD0Lc9x4RuBIABx0GhpHyVu2QDAOi0pIIe34dQ5t7SoUkAcNT4xQNTUzkEB
         32q3Hxkf1mJMvDmLDxk6N9oO+tFwfrFcIdkYpif/ck6QO5TrRbEY5Ad7GST1B2n4Mug0
         n7rj6HXJVUnMP7SLdlFhEM4HA+DwLwVYvgC9EHFGcfz1PSRF9ypzTeavq1or1RQdd/9z
         7CAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324676; x=1796929476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LmX7n893CHkMr451WipDkPZFa/Or/+SXYL23vfpjvlM=;
        b=fOkXSnmoBAWCFgcSXEITjxsy2cIVre90/3O6qYSUckABIsq5jpPYFJVfk24vsedax1
         y1TPdTJKdpA5EdspuoK+WgH6MopeB8We3Hai0UxC/TB7IV1X8kb8r7gzpfRHKvLnXuly
         kqdxe196TSZuTqQ4S6l+ZtfTBr0Gq7XUqYIuQBc0iZWvpgJAqIYbvsO5tPW6aOIo4YGR
         9msGbcrcJOyMqhHgUms0NUf0fi53Ew+rINAvbxYt7FG1ecdVhmyMXh7pb2CRWmM5G0jq
         G2zn7+Sv+hMBZXzeR/WK5kkb8piWRBin/2UsmhhAcuy5axYnHWkFsUR/Kf/yxvdMi6Nm
         womw==
X-Forwarded-Encrypted: i=1; AL+hErHbXvUcw9oA0fuN3JRW2FEt/EDSZS5EvVUqGpDaD//NUvsMKStyD4VYPBdl2sXjPJiyN9pUhta2Iv3vPpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/j5lc8DeyErKE7XdvU6G/O+ES8ioGjXhIjuvd7B5i9TaYKqh7j
	8/LdEAHQ7rJMFzA0aXsCEpbLjNae24huDXOgmKXAV0cttlNkMFmvLeCX
X-Gm-Gg: AZFdTZfyZqL6Jbca98xbYFnI2KGZMhW/dd+55uoHfPM6SrLzXN0Lg0Z9Ba5oCi1VzkE
	YYRD1psT8PGKKEffQk/ouGmA4xkcBg0pOBTWvziwYvL9mHr7Zc68Vu0MnQv4CD31x925KOqLxm7
	F8BsiNzN43Gbh3o5fJHfNeszIudn3zTsxFRnabB9LK+VepOH4LTKlQzlCTskudceNKTzZmLs8X1
	qh9sWQDaH2v7CXv+49g0FC3DqEEzCgUonUrsF3TEUwc6NkIB1GjFdCYM/pc2LsCEEU6K2Pbr5T4
	ssj+Pce0l83hqzuf2FmFQVOC3Ix2lFk+uLsAlQguOusDbY8md9uHXjdOE6S0di5+Loj+cJLxAGv
	s1QZNxfrArdWJQp3ZLKZejH1I4LVXM285YUERtetMF/93rJrc3GD/vsj4PBUueFne0MHwps3D2L
	dlvYGV+vLNrtV2Af3UULb5p4snb42yex7aOrlDBc185e+qr03fm2Z7YXYPvSeczhT7cwqRD7BHv
	YOYL1oOeJs/5f6zf9bsOc0QzqTBVb4KiR6yhqoL/WgeWA111DHMc5GtJK+8HuVM7/qt30Nn0nF1
	/S2MH3T0PSyqCN6acRP3uv9ZLQ==
X-Received: by 2002:a05:6a00:4fcf:b0:8a0:5d6f:8a5b with SMTP id d2e1a72fcca58-8c87d70b055mr45082483b3a.50.1796324676191;
        Thu, 03 Dec 2026 11:04:36 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e996csm45923b3a.17.2026.12.03.11.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:04:35 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Fri, 4 Dec 2026 04:06:27 +0900
To: Alison Schofield <alison.schofield@intel.com>
Cc: Anisa Su <anisa.su887@gmail.com>, linux-cxl@vger.kernel.org,
	nvdimm@lists.linux.dev, linux-kernel@vger.kernel.org,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Fan Ni <nifan.cxl@gmail.com>, Li Ming <ming.li@zohomail.com>,
	Benjamin Cheatham <benjamin.cheatham@amd.com>,
	Gregory Price <gourry@gourry.net>,
	Richard Cheng <icheng@nvidia.com>
Subject: Re: [PATCH v1 01/14] cxl/core: Return endpoint decoder information
 from region search
Message-ID: <axG9sxqq19ZvihPw@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <20261104230445.66625-2-anisa.su@samsung.com>
 <awXX5vNLxf2cef24@aschofie-mobl2.lan>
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
In-Reply-To: <awXX5vNLxf2cef24@aschofie-mobl2.lan>

On Tue, Nov 24, 2026 at 10:31:02AM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:25AM +0900, Anisa Su wrote:
> > From: Ira Weiny <iweiny@kernel.org>
> > 
> > cxl_dpa_to_region() finds the region from a <DPA, device> tuple.
> > The search involves finding the device endpoint decoder as well.
> > 
> > Dynamic capacity extent processing uses the endpoint decoder HPA
> > information to calculate the HPA offset.  In addition, well behaved
> > extents should be contained within an endpoint decoder.
> > 
> > Return the endpoint decoder found to be used in subsequent DCD code.
> > 
> 
> "subsequent DCD code" reads like a pointer to later patches. The previous
> paragraph already names the user, perhaps just -
> "Return the endpoint decoder so that DC extent processing can use it."
> 
> (already tagged)
> 
Reworded to your suggestion.

Thanks,
Anisa
