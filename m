Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105264;
	b=LJCn9ybHM+trmOGnqpCkLzrMSBNE5YDrv7ZGAM9aL6oTFZdUyDpbTv5Xuh/7whz2wzY1
	 IHW/3381B+RwOWr/p8OzaM1hhD91FcFE32uQty23dVch4qedeg4OiqMt0l1QpGoNet9BI
	 M6V0z2MlsexFWwEqhdqITofQaA0sLrgNdpoLbRZGCCiepeM9THJUdttf/oRNrZ/mCDmDV
	 PAcpXWGdfb9q3VqleGVjzNUWqvtJ9FVzJKk7CoWCijYqJyvR9hNer10TmCZ1BpqnfvZ3F
	 4Su1Bz1t7vm/0OiA62zG7VGvlPdpGvZcaqm6UruR6ULHRuuJXgzg/ZYP8xkfDg9WS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
	b=38bGmyum/t1eVF/tTuNUIve86VBcVM603NIqjAuyljzKxJ7xy0136kg+zbebeiBD+GGh
	 CheBfcveUJGtgu6tORz8ZDvPTzHhf5Ah/m37vg4W9KzyCzR8DanCL/PjOPaOWHio96rWY
	 JKyTmz75dU0UsrgVrjCGU8Cu00qkToY09R3Cd7Zlxb6MQ5x40paQdGTWULyY3PZj4uoZQ
	 Lfji3D2/bLUoUUiIdPqyy/jUzSgqR4Lj2zhKkUAMyE/CMDYzHcT9PWxn/ziEg2QhmnBNe
	 c3DhD/ncavBLRImxvkkiNRxqaN6HEsLe64/hmiLGlruZ4yN0qFZouNUGYMDdIDDcCXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcQy6K0s;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B64606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcQy6K0s
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so17046877eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105264; x=1796710064; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
        b=HcQy6K0sOSSt8DFQxWFoFbwlEHLJivi2+d9tfYIGAUbo0/31pmp0JV5HzEBMTSyN4k
         5M2M6PbLavVTjNzNxj4s0ud7mKjdpZK6Be9A6Tsx6gzq23BO9LMtG7WAqcXv0hMMZDJ9
         9m6tMEGZbYACRUF1KM0GAKdMolvNNSyqto2UePI7zzLpneXBHxjF6GCaSIYYPyRdiFEE
         ABl/g+hc11W5oEYPEwgK6gEtXuVOVhWDX9yKETMfOuMi6Nr86qLwx0HVWl9tXq13342Y
         S7FumHh3aOGOAvxJsh5JzBShL8FeqFcwwmw7U2rP8dDEKCNhl35sSnkamKZlPmsrLfA7
         q87Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105264; x=1796710064;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lKX80qtbP9CfTzWcjxBTFriI7C++ly+UhfBONZO3tUo=;
        b=EumbI5kifPTqU7GEdceeSLQxtTU1kFZl7MRZamgV8oKLEs6qN1AwyDX2sNVomYLgoc
         ih7TmEri+DE/61SAsnp0tq+1W0pQyoQ0ZEiu96u0NvbODsS5j3q828Ee9ENyHBb2DbNo
         VbvI/uDhqiXNJXBvx9YOL52pe+fqYP2rjp0DRyXupo0fMoL4xFZf4iwmbVR3W+al0Wp7
         dTRwL99abZB44dKUotaFhMM2+aWG7bDz3Hh0E0lz1z53+bWbqiKc5KdjRxRPQuqEEwWJ
         +fmuW3b3OEW0m0cv9AoRM+XcVELPFXrNjGmF3pE0ykJ49xS8vkMVoMPw61P3bobJq2FR
         lXWQ==
X-Forwarded-Encrypted: i=1; AL+hErFK3fRbjA0d7UnVIl7ot/Kfr9A5GqDk2aFO/d6LPUTqtPHrH0hO1i6l0JpCOYxqBs2+C2hrAmBbMR+QWBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oe+Dw/La+o5gyGhzBlsekQ3CSa1lupYrlQ8pHO7ZnfOJKe2Bb
	bgY2806ct90fHsUUm3lq1jLif/nsIihuE+1nsRzd0YOvg6eeHZG85omW
X-Gm-Gg: AZFdTZeweohSV+oNTvqdgGayRaZdWSw59TGvpHdiA8LAH09Pl6JTX75P6Xf+XYL1Gtp
	/yIwbA8HGwNfoCYkEOHyiLnw41PInU1BDzCw32/NlNWzBBmrXeuBMIaI/OugLGoOGIv7Zmm0xJ8
	4ZgxeqhZ8Z1rDKIYgvUTOoK2ViLu2rnHvzhi+HjeqMCLseOku4o3pnd55FvcvZ7yOlgRji84lcH
	cBTg7CIozLcechLQywSD5+7h07OKA8on+DkP9s0jfUUPZuYloJx5gJ9ZN1fWlUQ17DCdo/d/VuL
	3Jv0OG/3Xdfm7R6z8ggsOYB+2oVMRb4tGambvJM90k4665ADVwFNf+o2NL6vwlFNr3kfH8w1CG5
	lH/fdHfBenrZo69EIMMYg7K2lN9Q/Y7DrRVqylSLWP36XeRDgan+ZcujjGNe1LFmbSexiTDf3cQ
	ZKw5ita3rEmuA44b63AZR6JlnVjrkKund3WxiVCnJa4we/9XGJbx9+zRuFjI8AG/KisdgFDq5TU
	7MXlxxNfbPx9Zttb4YoF7u3cR4ZO+JCrDHhKCtqNHuwr4rlz4XsxmHxKM5Thb+FhYsZhzqxMiY6
	yi8QxL7UCxlUxaq973gUgZxih65EcM11vcjyZqZT7NJIe5+GJleTyE8wyKym9EYYL6WiPg==
X-Received: by 2002:a05:7301:d194:b0:35e:f4ac:5f8e with SMTP id 5a478bee46e88-3856925be77mr31331266eec.0.1796105263580;
        Mon, 30 Nov 2026 22:07:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm117912985eec.21.2026.11.30.22.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:07:42 -0800 (PST)
Date: Mon, 30 Nov 2026 22:07:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: ili210x - widen the firmware address types
Message-ID: <aw5kJpOA_gXzX_QD@google.com>
References: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>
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
In-Reply-To: <20261201035212.105-1-chenaibing@cmss.chinamobile.com>

On Tue, Dec 01, 2026 at 11:52:12AM +0800, Aibing Chen wrote:
> The firmware write command carries a 3-byte address, but the address
> variables are all u16, so an address of 0x10000 is truncated to 0.  The
> firmware blob validation explicitly allows the last block to end at
> SZ_64K, so df_end can reach 0x10000 and the dataflash area is then never
> written.
> 
> Widen end, start, fw_addr, ac_end and df_end to u32, from the ihex parser
> down to ili210x_firmware_update(), so that the full 3-byte address range
> reaches the command.  Use put_unaligned_be24() for the address and for
> the CRC instead of the open-coded byte shifts; the CRC is 16 bit, so its
> upper byte is the constant zero.
> 
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/all/202112071130.VjoibOrG-lkp@intel.com/
> Fixes: c6ac8f0b4ca9 ("Input: ili210x - add ili251x firmware update support")

Applied, thank you.

-- 
Dmitry
