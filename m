Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364827;
	b=kzwr+wvFhPotjdekVUPuZdBHlRA5Hjr3svani9dcj+di1TfdnX79E27jdYYT93OykXrf
	 OchV5uHv0xkbQOx58jxNxBMUPchOUQXp3uckaaCXq9DTOI/UvpJSnypBfUILvJjacRIOt
	 odznFB9fDiS/dQRUa5YbS7Pe6wDfn1DBTafoFb76vYICLTgDJRTVdsyGAPLgH2hQ97qw3
	 fa15QQly7o02I6skvUgqOqcVJCebiHSAncN0+G+8MVDPTqfztSOisvJ8cUY2oyttdb9Cg
	 AAMxcQMEdq/VN7yyrzT9Khn2kAo/LiE+pia/NKmSoZpqwNmp7yjVKFKBdrq3o7N42VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
	b=oojGqJkg6YRNvp+dds1rX6H3OoWcFAHIaSD+JL1zU5/UuaTybNUfz050+JuURVL9/mOn
	 RJRPKOgv4pL0bY0kpBowYA6EPWtRfk1FcUxpLTryapMs87uVFedo8DVcyYRBsFZiO2igf
	 qfMNg4bs7YbrFIaNwoLn/qWY71tapMous1LfXQbN9xkSOaTvHe7bbpozYHvb/447pwu16
	 SA8Ht8idPRfrLQxAktjxoZP0aiNBbTr1dfy3b7oiM88TpNHni8G/FBBPlW4383iNHDvIP
	 3bJbUg49hJB7MC6ccMIwe+CE6riWtq+i+ax6auiCk/xs7Q2odam4V7nHELTwC3PTtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P3aJ47Si;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B727B606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B727B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P3aJ47Si
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so9615ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797364826; x=1797969626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
        b=P3aJ47SiILpCx+5cr8Gdwv6asU1iHJJkMCg6GKcz2Xk+fRIKw1zvUsqroJE5uD6voD
         KLFuF/Eb+vM/jrylgW9Avz7BLGGrIXOXwDsfSSc0rNx3jD2s9O5WH1Lv0iA330FL/WiU
         J4xsIHG9uZDKWGHaJBMG0tYlsm1KnGkahnragvsg5k6817IWnOh38cGM44eJnjtGJD8+
         Lmct773vPwSFYJtGS2t0NhBgRpHNyymdT+K+h83HYZiFUFIl5qjb/QlcEhs51Y76LBZ+
         2dDyVp7DAz4LX+Vxl4YJE60EYypCZeztPQyqbDOrtfu4q9OkYQ3FbiHa4DjeAxt6mJOV
         EQ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364826; x=1797969626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51XoOUr/tKgxSjbspCJi2NqLn2+uvcIKLUODW1ulwRE=;
        b=c4koPFq4AhtaiJmJu6GgI5xuyRKv3UmU5pGQTLshJ7qL8z5PZa8SKTcaOlmkA7+E0D
         AtbW4ejPds6B61RXUx4+abPwfnZCRE+W/IgF4EpRrGo2ivDiKarXhKT1TseXbPuEGj76
         RmAgvgpjzymxmb1HGdhkFECaRYKpKPxg7t2j+8maONRoNnhFplSF8hBbrdYDwOaxql55
         WF/SPvfAR3KNSShNdUuXGe/fdBjQR9QnoDUD1SFdoYNLeEFbMxxSXp0bioiCR85UwM+T
         gs+1kxCNuDbAttAesQnLUNCQCsb8/LQsPDvjGpX3JjunkBPRFo9mEIPPgZxAq4LYo7KL
         SG1A==
X-Forwarded-Encrypted: i=1; AL+hErFhLWMQL4Pmyr/kJAHt6Gov+KmDs95H3bHEI5YfgYw9/ciNp+iug66nksiJ0PQfH8OScAmF6H70xCYjNZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC/Ydc2EThsVwZ4qHhwb3WGFOxeZsY+hdHSp416PoSI51sWJ7V
	AEoiA4WVS9JD05snF44REIA1sxyoJimTKu3XhNZ3SLxM7+I64PrgxhsEcwjWW7W7/A==
X-Gm-Gg: AZFdTZcKvEQq9YrmQo63H/UDTEfu8ALKIz6tmz6JxsuAl5Z69UQ979p08VSiQRNcoeY
	bnL9QQwtSjT/vJw2C+Wy+FSAowpm/l/S01X9ITnf7RAUaZfQ972B2pgKn8GEB8Y4sr9I6aCmzKJ
	Io44pHq2QZftFcyiGXc8GxmcQaWjUUL+XION52kEEvewam0JZn+WUiZ1Fr22KdBVOT+d/ZpP5bv
	KsDlYD8fFiRmT1mqmCSTT0mC0nHmKC4QmADtJWHNu1AQD2kx0Mtwtls52ldd4MrsssxMuIKoWaQ
	rBUoFAAYmzRJo9iXODnquIJvYy8R0AlTNv9zjf+MHA/dD39nisxM4k70KIE/yjUFnRbjDE766HJ
	mDs2DPS2+VCqxfbS3+/s6tkPeV8bQDPAfU2SnBj1V+zakyI/zpQQi28t1shBlUa8OxZQKZ4ZMBJ
	YQYI4UgJ5wkYzeWM2C2vlnuh2UnE2mcyfs4hDw77Dubb2hC8EfJSsNe+Vy6+LIR1Bz+RsrUgB88
	qxjGo2tabqUbn84Aca8K8ausA4tKh31wpWbmiN9JoiMWglZR93sT7bvFORv+RqV5nXdZUgbeTPU
	zth3Tal6zeZHxmPQAvSTdzi3SRumBvoS/RH4so09H8++ygx2jVkuvxZtdjVyE/NyDGVpOu4d6iv
	M7tfN2KfPcNVx6iE94FBE9QeC5Qsl8cGfEY6eCMIUwxY=
X-Received: by 2002:a17:903:476f:b0:2e6:f400:5655 with SMTP id d9443c01a7336-2f51d75c8a7mr843465ad.3.1797364825497;
        Tue, 15 Dec 2026 12:00:25 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm3124828b3a.13.2026.12.15.12.00.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:00:24 -0800 (PST)
Date: Tue, 15 Dec 2026 20:00:21 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Gerd Hoffmann <kraxel@redhat.com>, 
	Dave Airlie <airlied@redhat.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/gup: recheck i_size under the folio lock in
 memfd_pin_folios()
Message-ID: <ayGWc1xgyE83Oozv@google.com>
References: <20261214222854.2845225-1-skhawaja@google.com>
 <a63f397a-7b42-4273-8e18-76afaf7b2b01@kernel.org>
 <ayGBOgWFVb-gjbfl@google.com>
 <a8b5b566-b2fc-4c52-8a8e-10ec27e12ff9@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <a8b5b566-b2fc-4c52-8a8e-10ec27e12ff9@kernel.org>

On Tue, Dec 15, 2026 at 08:20:24PM +0100, David Hildenbrand (Arm) wrote:
>On 12/15/26 19:09, Samiullah Khawaja wrote:
>> On Tue, Dec 15, 2026 at 11:48:12AM +0100, David Hildenbrand (Arm) wrote:
>>> On 12/14/26 23:28, Samiullah Khawaja wrote:
>>>> memfd_pin_folios() checks the requested range against i_size once at
>>>> entry and then walks the page cache without looking at i_size again. If
>>>> the memfd is truncated and the same range is filled again with
>>>> fallocate(FALLOC_FL_KEEP_SIZE) while the pin is in progress, the lookup
>>>> finds folios past EOF and pins them.
>>>>
>>>> Check the folio position against i_size under the folio lock, next to
>>>> the folio->mapping recheck, and fail the pin if the folio is past EOF.
>>>>
>>>> Tested with a reproducer that truncates the tail of a memfd and fills it
>>>> again with fallocate(FALLOC_FL_KEEP_SIZE) while IOMMU_IOAS_MAP_FILE maps
>>>> it into an iommufd mock domain. Without this patch 121 of 2000 maps
>>>> pinned folios past EOF, with it none did. The iommufd selftests show no
>>>> change.
>>>
>>> Why do we care? it's such an obscure scenario, and if no reasonable workload
>>> triggers this we can just ignore it.
>>
>> Sashiko found this while I was working on the liveupdate iommu series,
>> Basically this means that iommufd might have mapped some memory that is
>> not preserved by memfd as it is after EOF. So this might have UAFs in
>> the next kernel.
>
>UAF for the next kernel ... with liveupdate. There is nothing broken for
>non-liveupdate kernels.
>
>For live-update, can't user space pin within file size, then truncate + re-grow
>and effectively trigger the same problem?

That is a different case, basically the memfd was modified after the
mappings, and we agreed on tracking those truncate/re-grow etc using a
flag. It is on my TODOs for later.

https://lore.kernel.org/all/auTR9SnDLsLVmnJ7@google.com/

I think this problem is a race where iommufd/udmabuf ends up mapping
memory that is beyond EOF. But I think the tracking solution mentioned
above can work for the liveupdate case.

I will drop this one.

Thanks for looking at it,
Sami
