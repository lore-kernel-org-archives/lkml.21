Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796862924;
	b=SzzQVauoFoGdrHCS5VS3S+laJTk7C/wodM1uDiH3fFb/Xz4vlpJXdM/5LgaH1E/Y1Fve
	 agGCrySCO/O39Dniee00PiXLf2EYnKE2yEgLSuFA5rLtBJFjsKOyt4sOcIzFQ7UNcfqzz
	 e8xQKkWPrU6t6kU5CoA69VAzqjtjF3KuEjvnxnPAN/svmLSJ7onVctZ7WspSN5VF52ePh
	 NULDxJUmdNhpbSD/hM+dc0gcs/pJ3Z3LExzRqdRCUGf+MoRt7+PLwtwSFJDbmVpGh/U67
	 RzfdGuBeRQLhxDUuJJTH6HTI4Wx2wzl3r1N64Chc3s+AJZgRkTLcS282oeFq8uXjXbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
	b=g2DvwSe0+F6wM4pbqJWVmptu4nnPLgw6XST5KR0/rqkqYw87Ww4izSuxmz1Js92g14Jb
	 EC97pW3otwd7u8TwlnS5Ujh8tpVv2GvutM7r+XqmO+FDpZh4j8/4QGUQU4ofjZX/yHhZX
	 7KkCSjk7DKKvR6b4MvlgVm6cYCm48WbsmJGdAx9I2d3BeGlWqFxyrRuSFI2I1VRZnFwMg
	 OR9nktsEu2aZyEoHnQKK3eusJkggclNv65MrjrojrqpQkJj2fP5MiZwcOw+AaeLplvJzY
	 wWM93juKQuZC+1aKbw9GFZm/ieOc582ekVAkHsjzIUDtBeV4faeuXu3MFLPUIy8YAWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNTFKTx0;
	arc=fail smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017E5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 017E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNTFKTx0
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so1232013f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:35:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862922; cv=none;
        d=google.com; s=arc-20260327;
        b=j/KSrXw4j0/Nx0gT2fzMsY9b0oq2H4lG8hA+aMfF0LTpmHE3QXYYjoPI+6nuElM5xn
         oPAn3l7HiVLeMLgTmjHj6ofrligjanjEFdyNmm8Cp9BlpkUl7QZkXZUYpfhhreVO5RqO
         YwGsKjnZvJzzp/OSAqmnrlti/UZ8vv4YpZiSEg8MUZI4x9hAI7Bjdj/HGnX6gRjY7auL
         BI3G71DUSR2Vhk2/wmdXhRHmFTNdtb6gQ3vdAULmaobZErkNZXKxiqz1hzOFuLmhOcF1
         VAmNWbME30//rjWgMtduATblB42FFCrP5AvGP5XVL4NfPg8Gr5XAnwb6FGD3HycAdCLI
         kEHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        fh=uwcw5QXD+DUPsFFFlxafCY0dIvoKxexxJoUd3e1DLLo=;
        b=f+Ljy1pDZxCOzPHOMaAgOv5ks4duPgbTii/ayhgTPqolH8KGr8E1rSVNwMMl8/ScAe
         1i1gwfTFuRHF+zvlQDC7INeEFT1bvIEAaotHro8NXE+rFXVLf4Lo0+sAeP90iR8AqOD4
         TucHyFqn++30izbp6i/PksDgX1Be286/kI1jifc1zpH1IzxNFJBcLRKyR21XtsYA1ptr
         ntC0LWtIVsCL8WLxU5zWVhDyt8OtTWcKde4lezV1dtUhnTSGBqAZmwNviMqrktedfiYi
         lUxFo7yjaZHDlSb+XjDvCzNkFbUuDJ4ZcgI1+GjsKKCEZXqzX5nZt2eYzOW7FnnkR+rr
         NvQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862922; x=1797467722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=fNTFKTx0mszo7xLs81ShsbJkyG5QfXqxjQf6WbicEpK7BOEm55xeReU+GI0zFq0fJE
         QC/bVaHeLR3wR4V4TZ05B28kDn9Q+4Krrqn7f5vXDbkRF1P1+9Af/FnDfjpSJLqxvl/a
         hDzI/xl7xM16J/LfqTlLOVMEaZuUmL4Ba8zPMVlQ+UWsKGmorzM7/iSDuchiotOcZaH0
         ppYO9waDEX6IfxlCQbrBJIjp8nQPvlIrA8716B6O7NosJcEhGJVcjEAbg8EMp60wTfls
         I3VDrtDs9mD2TRyI82WlIzdfk3CGSnXNZhF/xN1pl5uVYeVSPl1CTmrzm+szid5VW/EP
         6uAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862922; x=1797467722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=pcrdOd7ZlwQJHhPojgd3j3GbQc3zOuCnLo85GyDeVRRXGCIHM7ToW6tb+ITAXO1pnT
         2Dvn4tuMweblbeHAp4GSSbmQ+Tb56hEdmoIFIi01RnD7SBchMNrKFSOrA+Zg/mXHUMeK
         dt1R+6bllWcA5t99PbX3nFG+zcUBqKzVr1DPQr6418ENXo2HSNPqvMNxx9FJ6BF6hjeE
         68qATaCwi3pRpyiGPYwVXhBIfB9x/zaY2ahgAAVmiOQFGebDbWy+Lthz0ARg0aeA67lO
         IKuWgjm+LZegJorI4SK+wAPe5QuFdiheieLhKYdKG9RwRqUciSCYEzmqQhxxpk9z7ua9
         CHWQ==
X-Forwarded-Encrypted: i=1; AL+hErHgWCm2HMjVDY5zzOcVSC5YgjNgwSwMFfLsT6wNKrq9dOW9rbYPFMHYEGgbHr2RsMcZrGrcn8GTyczUL5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsaKe9ft2BWWAxPFmQQzIsCOa6r9V/qqLcQxOF2GEFYuVNqTEY
	iIILydbSxsnaSFgVZtYbXRimAN+gaJCjrMugkTTvsy+1tLMI46rCsL6mJ52SzZTFWG2G3LbFt+4
	IB6Jk4ye3gxQFkihkWMGWPk135lfNy9k=
X-Gm-Gg: AZFdTZeb+hVpiL+ve5/7XZ3pAx2TafZkCI7cWpT6cqyTwDhHk7I3KZzJ+hW/bUUfr+v
	wdHVyCzBg4q1j1AeBvEdvYVArX8vnJZp85yXsAcVY/00EjBRJxoYEU90p4k20xcRD2FcX5j5elc
	WgugLZHd27PBzdAOiF7lv5ewQDqGgk08we/LxogXeFhBXFpr7uAgwTSt7eyrd3BA128rB59Af6r
	EE18igG2ju+atGRZvnUEY33nGpaAmeiYNbAviwYhZA43gKVrCftRR/6ECi7V/qRoFe42Uw3Upi7
	i0i93KEj01itopItbPTTKWFxM5+Ku21dUph25VdQ2p7YFohvb5O4DvlZ85M1G7g0LolRS9iiWsL
	qSujNjxJRFJo1q1lvVll3RT0uKAfvhDntZbEnnKCdOk3SxIbelf7RRY2uQJ3vFdOZGlYrNmK+Od
	K8jUoS74EPtpjihRz/qFZ01fTTDRlOtMxPWF582UpwwGGttMjL+UBW
X-Received: by 2002:a05:6000:238a:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4e040bf7578mr8100648f8f.6.1796862922323; Wed, 09 Dec 2026
 16:35:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
 <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
In-Reply-To: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:35:10 +0700
X-Gm-Features: Aa3M54pzTvDZJPxXreY3L3wZdIjWPx2t1S5ckn1y_Kjq95B_ELUZ-oX2zJ1pvCk
Message-ID: <CAKEwX=PujKxAp82gAzpus5hPiuk9oDB74PMCRVHPNgmsjiN3AQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:24=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.

Neato - thanks for digging into memcg and page allocator code to double che=
ck :)

Acked-by: Nhat Pham <nphamcs@gmail.com>
