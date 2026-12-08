Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724493;
	b=A/AdqNQjkMG5j3vF24Pfv8rpLQZIlMmlXmgNi27MgnzjWGT5blOBEPfAI7ptmV1PelA4
	 HL6ro8mUaQ5e42/FEIHIGYLsbU1Y+hD7/48hby5L0gok4EHeXgS3GbyK6Zfn1ur0ab4zN
	 zwudKowvdjdyLr3SsiAucom1BpDd4b45XFSFGZJZ5CCshoA8tQakl/Db6Ks+ZqVEmcoIQ
	 xmf4SZs3W6OqazG/hCng7p2YxxxX/wm4uC3D5/EwQqzd99sc+aCe2kGpnxXAYh8ksS2Im
	 /ei/Nx5XZXPS2Q0K7/gBnid3rHxqN79HrwWDyhr6c4HzidhEOfgYpMEegHK4yVDX7nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
	b=pDUbXsFM9qlda6n5HHt0INbr4x/SLvfmn+soIBLLA4GPa8N/PXwkY21eEE9NSffhzTXm
	 /NMHLV4pc6yawesPxLLHVBSKdkaMi7m55Xvh//Qf53zoYSUQroPRuK5kuRijrR6MqPbnY
	 eM1GRELQ8str/1IghKZJMCG143pOfLTXkGrnsHvSR233BZSi96iSLEA0tUyJthDZ8iLYC
	 FUXExPz5dCoI+7P7KwIebAzkh1Jw0eS891upA5Mz5Fcs07tLW2BVaeK72ZNBEIiEZoghA
	 KpiJcl7oPrXPoNZuLUy09Wu9t/TTg0mVjko0xJHacO2qDPOsTgYNVUoftLVTzhOVAIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJQJIYqY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6376E606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6376E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jJQJIYqY
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b0399a8e99so5159021fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724491; cv=none;
        d=google.com; s=arc-20260327;
        b=ilV3yAmh/SMqsXZOOPmZVBPbX4CjRD/HIzAsH6Lqvu3ZcRu4FXob9fH+zLm902SNS1
         Wfasm+n4Zl/dMRsZQYcXsAz2TF8nu99XTKnPPeZ1zPWrnpUg6npidE2ROSNWUy/y+xFT
         6W/T1ZqWT17R9irO+C5Sk/2H/EV38ZLNuiD5eekTUGdhr0o3MZiFzAMqzOka4NkMZ4yh
         xzhSk5meATziwSPzlVO/aQj4byZlkiw5hfcIi9jzDriyE0RfkaekYfaziXc8HGtbQK/h
         n5TtJD2cUr4UlD5hYpIRrfaZKRL1HWgmUVjCEdUjgeXyjNGfLup8AU2ctkCwgeVBUvYn
         Pi8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        fh=+OwlP+B5gmbhnFU0oDhRP/dc5wBAZqUrQhrjmThi7Bw=;
        b=X51udMj64RjZD0/kCV2Uzv5TixSS2Kg0eBMqlhVnz/ehFQl9Blxy+mh/DHfcVA4IwW
         oY1F15uxPyQ/iW7NlcAP7Nbfb3sfIqlleOCf1ZVucBC4s9wqWWLzPAJqfh54Ih4eNDCb
         Ne+ubnfK5TFZ/fKKexN9PD602DV4HpJnD9wN3dWkUBmPA2frY+Un+HnivBN8ltThRPg9
         PGA2joePvVGD5a5ug2l4zZQ/QyHykA8gU9Sfm0hEtzZctc0mZpRnHVMCj+Oyzl+tDK4v
         CfX7G1C+4y+7XICJ27wVUGOF/y39xD20QY/n/BxSMtTtJem7RC6YnL+sp+pfti2m//xc
         ed7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724491; x=1797329291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        b=jJQJIYqYjmt4SiP/mn/II4P5NeQBKndoj+O3KuO+7AzCiQwxO2JTkM64G+zWOZpF1v
         Q6EprSwYGMhb836UHulvYKcjl9rQtioQHv+R2BfvFn+KM4Sxk23U6F97YAbzTHhLrc0+
         cLRF/BBt9a8W5hYvYBwn5qnR0C3v5S2WmiDtUuKlVEgN6UoeNO+vdYexthJJdsn4QkyO
         muLU0k2YwHbbGTKfeJRoIekiBZn+c46Oe4SzGD+Ze1oXi2SXywXo0J8WXvacvgjcA/iG
         jqsIbmVK9SPMRFObtargDKn+Cp1BizPsmBzwHGGYxkndu15Ws3kjiP0sOx1r3VEK3dkD
         kPTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724491; x=1797329291;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RCmnHBQzHJmkfPTTvrCIlifxOQpRo3zD0Wmm57hky9I=;
        b=Gi8d/LMYQq5oQmWOplUN0AyVx1I38ljJUaKR7pPvdLX/7IdGTOiB/jGwXVKsQ62hFV
         opae1y/2hBwuTuFmXR7gT68NR2JYjvX56Y1Y3vxjSftOKx+dquOfy6x34GEX+CeQ1bxv
         h6rEljpLTJcvyJcoVxkNGDVkdzZHieX9bq50FWekmJkHW6zRjxIU06qz/fVkfX8Jcv5x
         nzLDJoPjEbzxoCgYshYxP4whD/4IY9NWt0VGtVEC77p31bDotSgJuI79xlHh66TiMWNN
         V025AJypEWLQ5xXoy03PjF9B70gbHktic/WCapiRiYQsA2ZHh+YkqvW+vVLDHY+1htxR
         UZ4A==
X-Forwarded-Encrypted: i=1; AL+hErGNFm2NlVgD88fIh+TXAkSjy3iUea3llRtZMfDFYDgLZaV80vlHyzQ0zdeubN2L4uWL9UGoXIW7oq1FWWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGz8Kq719FSdi7efjDH4aAU6AIyNK6rR4PZdDZw3s3PmqjzKMhF
	W7csO3ZVOYwBUD7x7jB1PMz2OxbDEXQrEoXciC2MPKxrhTiyKA7HSwwDnU8exvSFZv4U3PWjgsn
	e+Wc24dm09+8XRJ2BrRHueH/eQiCmWOs=
X-Gm-Gg: AZFdTZd6jdgQOu/Nqh4/xzBB8WH+pXqI31oIO0nZgG8wIEz6OBMseGeMxVMR55nCls5
	59neOmUHjBEyPXe3OsJXjBeGuXodqeaVJZKTuDjboIwMJA1HZHyAtFVojXWYIF0wr/5hx6C+0TJ
	XDXXbRpCp4Bde7HfufoBRk1d1d80FTuWFox0o8p1cVAlfWL+BNBoqb2aEFD2JLsvcUTe1H1o2df
	lEtoLjhX1CgkwFItWsGFvAOHBT0R402eqTKt7SOZXwXe8Rg6u3QtaS4nJDOvNb4u8DrB4fJw7oN
	0qRvoFsXatVatkZa/XYdh0qsgfhUMs5owwTxYG2KyAa0j5ItTa49wQwXOYAsazN3sOFcMlfg6Is
	moMaxtCwyfDznmD5fYn9gXO5dg8sApqqQfZ0fquW/NpzJ0aHt5WIhs7pYsp5zuN0U5qeMRVfR5J
	R9JKzbwHK8f4ywKRCneKEmV+gpLb9SORgH3gXArKB5X3rUIVfp49RRyJA=
X-Received: by 2002:a05:6512:3402:b0:5c1:ace3:1297 with SMTP id
 2adb3069b0e04-5c386186ff9mr3612212e87.30.1796724491316; Tue, 08 Dec 2026
 02:08:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207210723.703678-1-usama.arif@linux.dev> <axcuvMMSzb7Y8y_-@google.com>
 <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
In-Reply-To: <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:07:58 +0700
X-Gm-Features: Aa3M54pV7621CVm6GITlM0cL9Uk_wewzvfttfXp5_LrfUtl7ftUGVgDg3t6cci0
Message-ID: <CAKEwX=PE=LRN449-s8f-TGRKsyfVTca23fsMBEBw+3dGi0WLog@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Yosry Ahmed <yosry@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, 
	kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:31=E2=80=AFAM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 07/12/2026 14:10, Yosry Ahmed wrote:
> > On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
> >> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
> >> synchronous devices") made the allocator take free clusters before
> >> nonfull ones on non-synchronous devices, so that the slots of a reclai=
m
> >> batch are contiguous and their writes can be merged.
> >>
> >> With zswap, swapout normally doesn't write to the device, so there is
> >> nothing to merge. But slots still pin metadata: a cluster keeps its
> >> swap and memcg tables until all 512 of its slots are free, and the
> >> zswap xarray needs a node for every 64-slot range with an entry.
> >> Preferring free clusters spreads long-lived entries across the device,
> >> so the metadata grows with the device size rather than with the amount
> >> of swapped memory.
> >>
> >> On a Meta production host with a 256G swapfile behind zswap, replaying
> >> two hours of swap slot allocations and frees with free-first populates
> >> more than twice as many clusters as nonfull-first, ~180M of extra
> >> metadata, and it is still taking fresh clusters at the end. Left
> >> running, it would populate the whole swapfile, for 640M of swap tables
> >> alone.
> >>
> >> Let's treat zswap like a synchronous device and fill nonfull clusters
> >> first when it is enabled. Discard devices keep spreading their writes.
> >> The cost is that pages zswap still sends to the device, on a rejected
> >> store or on writeback, may merge less well.
> >>
> >> In a VM with a 768M swapfile and a mix of short- and long-lived swap
> >> entries, free-first ends up with all 384 clusters populated; with this
> >> patch, 129 are, against the 122 needed.
> >>
> >> zswap_is_enabled() can change at runtime, so evaluate the policy once
> >> per allocation attempt. Otherwise, a toggle between the two checks in
> >> cluster_alloc_swap_entry() could skip the free list entirely.
> >
> > No SoB? :)
> >
>
> Ahh forgot to add -S when committing, thanks for pointing it out!
>
> Not sure if I will need to resend the patch(?) but adding it here:
>
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
>
> > I assume that with vswap we can get rid of such hacks/workarounds
> > because the virtual and physical swap spaces are different?
> >
>
> Yes, with vswap zswap entries only take virtual slots, so this
> would not be needed.

We're just kicking the can to vswap allocation, lol. I think vswap
will also need to subscribe to this function (I don't think I
subscribe it as sync IO).

But eh, nothing has landed.
