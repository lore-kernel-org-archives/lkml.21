Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869825;
	b=RQmySqA9XLRNSxs5GYXB3pRXlZWm+Gd2EDIlwusE6S/iSYMjRpaiBShdmn6sGPjF2q35
	 ZsMSxZD1+1RpH59elAQusazsu4S7V/tNO7skigAkFinYBjq5Mb6GWGpKQ2YN/Ne6Ju5nr
	 jteInzNzTTJV3Ee7jVd4v5XxkMaMCewGiycPmMmdX9aN4RiFxqyeJHxebYv+L6ezRNJbQ
	 9qVlX6UJpgimIwJg2PoqvSDt/PxPxDEJXO0hJA8x4+mZ5zTGSje2g10xtTWtwz63VVpR+
	 HCFk4s6hQ87jEvNsn4svWz3JzQEwuA3VKZkH5WNgkDgTkD1a5gM1nI3E329PgVTdp1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
	b=DFkcSFAetuIeKgpd0fbd+896/eE/BApFyB/xLSOPGv3C60kJSHSrQTR81HNHQ36MlTPe
	 Zc6BHkKoRKLzXTUa5SYLC+eaFHI0nRHJHCPi4L4nQju43HpToh/v6mclcJ+rKPnwZH7Lg
	 Vj9bJyKfYmGR1nQzrqzwyk50Kc2+Km6JDTnLipnd0rCXClwzyVYjWOT2UaxXis1DcLHJy
	 wE4gGAz/3ph8E2YyL2BfNbOo1USmnuiNJ8L1WxpOjNFBUgAC1FzqpE74vRJoZXaIennRR
	 Z9CPexp45uSKnlxiw4a/znG/0Ij7IEgbozK1GCL33T8WX4GCeMEz7SnnH2WT2Afmglw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QyOibylE;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50FE606A6BC
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50FE606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=QyOibylE
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5f67966adso1271217b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796869823; x=1797474623; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=QyOibylEc27TYQN1UnQAb0WtNf8I+vQIAz1+Rj36vElCRGhIR4KHRIaLVg/ecIjkO+
         i1tuZvvHLysZV3ZPvkTp31i1Z5Y6IvPWV3JFWi/9ckMb+AgP+2p3q20qCQfHknRhb0r2
         vO/YbHwWucS2BbrBnPlxi4jZKbj9SPGFk9Q9M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869823; x=1797474623;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL2GozmJYGu14OZ/LGh3fbrEBpWtG3RjLJY5lYP52PI=;
        b=ngqT4K8o8EDJAqyolTSAft4jo/ZKmRPpbKDfEf3oPljVphNLz1bxGhwlB4/UEmNVXM
         cjlBQxfKVDhWiIb66MupTPOqMce5K2npT7RO4F4gvAuAaQ7nd69Y/k5PcLXyUaZiqh1b
         9qnvdEUj8YGrZsud0k7jcn48FTVjCYEJ7w8Sga7RsnyPND/plTakTlP3vtFDFfjzMoxW
         IKlOUY2AdD9r6NjydhCzSz1X8pi/6k4Nf33DPPwNAx5M09L+VtW5ebQgdsDDHTDpsVQC
         N35mQyvAZ7Msg8IV64tOuyZ8cfOXYvXrFU3Gkj0UjhEIvncxHQk/K+49DDQ7WTXSzCdq
         hoZA==
X-Forwarded-Encrypted: i=1; AL+hErF8hmcA+cu9+0JH2E09sw98bHAKCthnWIajbj+4chWP8hReEEz8O4Jh8J6dQLWurzz8gYmAlEXwqGzaOVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gywQHkiGCqGuc8RL/0mkrKEIKxdFRsvI1B22WeSKYw26WZD4b
	adalectzwxvWW7cTcqlys67HRH7KBEWo5x7yT4aYKEQmDSdGYEjQqaE4uqxtFLyKKNI=
X-Gm-Gg: AZFdTZeZvJxGmwPsz+NVBYiXueFx+pHLQ+uCFemTNGW22vu1jdxoe87596iKmp9M3lE
	mgJovm+2foJ7a5qv7/R8E2GyesCYC9eJxR4mWDeO8H2ZeGVzd4TrbPdZdhf8umf02s53/lLUzeH
	Ud4JHY7dj81lTOEVJ27Kqxz0FI1HXLJ2QhgfgUO7ki5b58A4GhR4J+RYE+LgP5G4fzFcCXMDdrq
	8GzwO9CHMaiGpMno735L1bF+E81010kEsY+7jiTnyxOBI051d8CV76l+GBbAt2+Rq+myJqmUDLA
	N277EeTZHWB86NLipAibOLeSCGPgp6jCvEKuAyxUbj1pbD5KFrYq7sCB3JyJSyhfyU0PiL57EhR
	aK8DaL1a/S7MKWZzSL4+uXWJbVXI3jSgrmTj69zTvV5Gk9/9dclY7wg5crGKX3E21A2Cj8aDpao
	pixPEoXrqY8Oz0KiMbSl65jmjgulF3Pc0caDW2VLOABbZtb8QNOU8NwMOdbydISIP7t25ndBvdn
	9C1cG/Yn/JrzbvBAerFVHm6vlotJ20YdeZpqQ3F5FwGXTt6IMa8l1t7Q9Q4GeyE2hLY2MHADtGH
	XqdoaKLzGZKD4pqkUMmicxkYqm+pxGO6UTmANyYv4VVdXdr8gtNVLGuaS4Ml5MemoWz35ZSq8R5
	7k48dLW2yYI6/Whtlk+7BMfH43BpsX1e2lhYjBqwA9S1gdyCZwZhV8zZCi/STGgkBswy9h0Uasq
	dZdXHTrsk79RpfT3MSgHlNRXHIPRDVXdBz+oc8bkevy1k1IjirWjYafkszYy22SaDE2H5h3bJAR
	TPuLC9zQV3KgDZP1wgz
X-Received: by 2002:a05:690c:5:b0:8b3:416:b1ae with SMTP id 00721157ae682-8b735aa522fmr24156457b3.16.1796869823410;
        Wed, 09 Dec 2026 18:30:23 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675752sm18635797b3.16.2026.12.09.18.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:30:22 -0800 (PST)
Date: Wed, 09 Dec 2026 21:30:20 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Baoquan He <baoquan.he@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <tatashin@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, Nick Terrell <terrelln@fb.com>,
 David Sterba <dsterba@suse.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, kexec@lists.infradead.org
Subject: Re: [PATCH 3/3] arm64: kexec_file: support zstd zboot images
In-Reply-To: <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
References: <20261209-zboot-loader-v1-0-a2965470b6f1@redhat.com>
 <20261209-zboot-loader-v1-3-a2965470b6f1@redhat.com>
Message-ID: <axoOvAk5RNbx4Qly@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Mukesh,

Mukesh Pilaniya writes:
>+	/* Uncompressed size: payload's last 4 bytes (gzip ISIZE or zstd). */
> 	isize = get_unaligned_le32(payload + payload_len - 4);

This is wrong for zstd because the size is only in the frame header:

    kexec_file(zboot): Implausible decompressed size 3460855772

>+	if (in_len <= ZBOOT_ZSTD_SIZE_LEN)
>+		return -EINVAL;
>+	in_len -= ZBOOT_ZSTD_SIZE_LEN;

For the same reason, this cuts the end off the frame. You can probably use
zstd_get_frame_header() and fall back to the le32 at payload + payload_len
for older images.

Thanks,

Chris
