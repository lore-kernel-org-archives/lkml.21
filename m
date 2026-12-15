Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298159;
	b=SOgVGZ6X3EQyEGsQC0Y5vRh9rgyCNQ7QcwhQWsqkD5al3gXW/tLM/rLZbI+HliMLxfpJ
	 CCYS4TOw2W7YqAxeTr4eD65T83fE4jwly/GUSEacmKqCnTdG0KARFJ6Lu16PZu1lLuvZB
	 Nxcps6BTePInQVYXxmu5tjL204PbbeVF/rAarCyPpX3kd27OM44axUp+RbA42ilPCZyZi
	 rs0u1gDoZC9ps2f0ekXIGIxMTVHZo5jxD2Q4CDA8x8+mQKHoX9tTvWLv3n7nnaIdmK+mF
	 kd756TDWzzDRWS3m1QNZxjDADePIZtFuqL3RiBe+HgW5F9s1q6xYmuq+tU1WPjYfrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
	b=grkK5hAAPacPb82cvOBaNNKxcdE7EkTqQXMCGo+6C0rJo0uImGCOtM7XxvULLffK1FKA
	 GZhutY2FQpPfsfphIxPDIzKfYprdIXn+TLB814sAef+TWrWTVv081xXTJPJYG2DfskPT8
	 CQjSxTxJjVKV2xUz6AKnz+6VRmAYR3rFqf6Pidst7DyIzxQiLXcnKL/C2ykX12OBzdvOC
	 FP4cqXzzLZQLF0OGLFCnu5MiWJ7j1cLltrYLaKRDEncO0lwUI/socZy8WZMKW5mpM9TVp
	 h9kJXToxTf+BOXMC6ePvY1sgOxXT5wLGdZ+ez/prQXdOlbzp+o/Wby7FQ/I7p7njlUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbkT6LRq;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776B606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6776B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kbkT6LRq
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so447186eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298158; x=1797902958; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=kbkT6LRqIsjpyvKEf/AXR6g/PnmFb3l9IyJz0SPUtQTAfTXqJ73lHpilFkor6OqQc+
         IOVfShuFEZk4n+KGVHZ2pNOIomt217+/4Ab/12iqeZ2KZpguRD5HHwgqS5OZ0dwoupRM
         UVR7uw4Axc02o2RNEINz7XYh7ABtW/ib1TctphaDwPcTkFSFRZJ947m7LqoIa5Csi1Gd
         f8vgMmoWjJtPSIHA3SDavh2rE7kSGuRPEKZFn0o/QSfPllHFG6oEo+sG0nvJYOZjMbFc
         aj5nNnHOBipuZpve1MqG4mPYfBZdbP90Xtp/VvULqsQmOgPJx3M63qntlFV7LMeYuj/N
         TbaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298158; x=1797902958;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Oe3nd4Jvnam9YPbSco8/sNmIcg6UdLREkyvYRet8LyA=;
        b=ukAPfMdgwLm2bHS4AN+mRyPNFhLCmy55iys+4Xp0RvYK965gDLmH95ZxUg2TXgZizm
         eZkaFtkJYW4Dg5iJDxzmM1I7EsnclxbVfuhFkt0Zj/eU2ui6ELFck2mpje5/j82bX+WW
         cT1KceY6MN/sIss7dCEOt8GiQUSC4okCrux2B7x/c3SdR181JQFyOp+oZdk6MauXvsgU
         NFJ+Byr0R1flb6C1tdRAOPQjgmcM8m/c5ECdpDXTD35SHrEKs6sMXrJrQXZrqShEdeFu
         hJSii0l4plWXZjZ4SpJ0bOi2ALSAazWwFmBJOxSv79+7RdZ9TRQQ0Dl4i8zFResDxOZt
         kVnA==
X-Forwarded-Encrypted: i=1; AL+hErFA9sP32CObSAs101BUhu2lPH5sHurUeCrLLytkhcsakEqI4ubMYyy+PgLxeShbHS0YEqTeHz69EPLbwOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uErKbMHA/urcqyLd47EMUFvC9Gh/aBWDO6pZsec127+N4ZJN8IO
	nk7aJ8FESZb3Rlr6TJzU1AngBF7v9xn1n2RvKHNZy9kwoLamJ6lxh5OV
X-Gm-Gg: AZFdTZf5ybWOy73/SuMQyCi+qfeM5ENAAEWAw8OB1Ekq/DCC2iseBoD6UKTk1SwuL/J
	lNyLsrVnDzlj0HnrZ+kmJ7vcTd/MBTm0WxT5tC+nJXF8pXsB00UWjX+3aC02BO311mIYPK37LZG
	XAm+JVYE3GZ16OCNHcHB+soN9ohHGfaGSSHA1iDJgW7Y2+gL9J3fACV4qKiYine1Z417JC2z7D3
	akVbRZpwe8eapnEcjvIBQ0nR2J0+kzx2aTkrPz18HIAMcNB7C6B1YO/eIjVIfvtqU63GMELl+rC
	ITazbxiAukVMfxDjD3WPMqMrdwpgh5p9RyQYQ3l2BsIKsvzYNZKQkkoB0HTmOJpEj/VLU1RCaE7
	LiYt28ZQlOZfg87hcZQM9dndGTT0sRH1cKFfI8kz2I2AvfmuUO/hqW3nGad03oU4UNTtQ1uKJ/9
	A1iYt3LQO58Wyh54/7U0MBKgnaHEp/c24sYaWIN4me24y5+ampEbw6kntyTLwCoivoBlZVVtFlt
	wcwQbIZ2TdpdMKqRv/16lT6oHHwY7bmW0vnH/pynPXc5tu3bGz/90IqiWOzdK8eWMfegkeUnccE
	Gro9A/qAF32+MgRNZwO6oW4qVPF/+iv0SUlDcfOMmFW2UaOG7eMXvOzrlUs=
X-Received: by 2002:a05:7300:7496:b0:387:6059:8c31 with SMTP id 5a478bee46e88-389fc941d63mr11418025eec.21.1797298158463;
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
Received: from cxlqual ([220.120.90.131])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a99329sm798004eec.29.2026.12.14.17.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:29:18 -0800 (PST)
From: Anisa Su <anisa.su887@gmail.com>
X-Google-Original-From: Anisa Su <anisa.su@samsung.com>
Date: Tue, 15 Dec 2026 10:30:54 +0900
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
Subject: Re: [PATCH v1 00/14] DCD CXL Series: Dynamic Capacity extent handling
Message-ID: <ayCYToK61fHxEy-R@cxlqual>
References: <20261104230445.66625-1-anisa.su@samsung.com>
 <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>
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
In-Reply-To: <aw4u7uT-0QW8DHob@aschofie-mobl2.lan>

On Mon, Nov 30, 2026 at 06:20:30PM -0800, Alison Schofield wrote:
> On Thu, Nov 05, 2026 at 08:02:24AM +0900, Anisa Su wrote:
> 
> snip to chat about testing only:
> 
> > Testing
> > =======
> > Build: every patch of the series builds drivers/cxl and drivers/dax
> > with CONFIG_CXL_REGION=y and =n.
> > 
> > NDCTL cxl_test:
> > - no regressions
> > - cxl-dcd.sh also passing although ndctl set is not posted with this series and
> > the tools/testing changes for mock DC regions is in the follow-up series
> 
> Hi Anisa,
> 
> The hardware testing here is great to see. A real DCD driven by a fabric
> manager over MCTP, covering a multi-extent chain, a repeated tag, an
> untagged extent on a shareable partition, unbind, an Add with no dax
> driver bound, and recovery after a reboot. 
> 
:)

> In addition to that I'd like to get something the CI can run. I get that
> nothing runs today without cxl-test changes, and some of the unit test
> depends on DAX, which is the next third of these patch sets.
> 
> Here are a couple of options that work w DCD still disabled for real devices:
> 
> cxl_test mocking:
> We could move the DC parts of the cxl_test mock into this series, with DCD
> enabled for mock memdevs only, so the add, release and recovery paths run
> against the mock and a test can check the tag_groupX.Y, untagged and
> extentX.Y devices and the responses the mock receives. This can exercise
> questions raised in this review: a tag spanning two regions, an Add response
> that fails, like an Add before the dax driver binds, a release during region
> teardown, and recovered extents that cross a decoder. (plus a few more)
> 
Made CXL half testable by itself.

Moved the 2 mock commits to this series. It also needs 4 CXL sysfs
patches (memX/dynamic_ram_1, tag_groupX.Y, extentX.Y, and
create_dynamic_rynamic_ram*_region root decoder attributes) so NDCTL can
create a DC region, check partition size, extent count/size/shared_extn_seq,
etc.

I'll send the NDCTL patches for this half with v2.

This does grow the series to 20 patches and the other half shrinks down
to 9. I was trying to keep both parts under 15ish?

> kunit tests:
> The kunit patches queued for 7.5 already adds a stub mailbox, which makes
> a quick* add for: Add and Release responses split across payloads with the
> More flag, extent list paging and generation retry, and the group
> checks, and a zero-length extent.
> 
> * quick may be unfair, but it's based on my recent experience using
> ai assistance for the cxl kunit series. Also I'd be willing to help out
> with any of these piece, cxl-test, cxl-dcd.sh, or kunit cases.
> 
I could add this to v3? But for v2, I've only added the mock stuff (as
described above), since it brings up the patch count to 20 + ndctl patches. Let's
see how that goes?

Thanks,
Anisa
> 
> -- Alison
> 
