Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796376365;
	b=AGw1BZzA2hNboWZWpBAsmWQ/9bkiuWdz8BwFeOWHK8mM4h94lCT9/li+zIB+gO4Ne81N
	 vP/g/A3yAjxJO2KBz9fUMi68xhTJlSFI4m4M0S+G5zzMa+XUTRWe3mrSBca3AncQaj7C0
	 z0LqFfxpTxxW8r41JYXbZGQfI38PEnCPNq7k42nu1N7Z0KDyi0m9yNyWfebogwdM/k/lq
	 Q0vPxIG1Nc4kgmxxSgGylW+ZmAKaAZMPPHjgBTv3HXavaBKC5/Zfw+ukmndhUHMpMUnqM
	 XBZXvor/1UIP1kCbQhm6wmCBcAnDSoLoU5XAzEYNA3uIPl6q5avb3+I5fuUeSe8sNjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
	b=b3MyYBb7eBvlrV0Ndoln86BZg7B3W691ziYfECEebANXlegXzF/lD6AjilTKymOtOYPL
	 kd42gS+6RorEK54kdSKzZHH09UuGDgjcYkeKfpp5S0K/6gjfVkfbrit/WBdC1ZwzzTxyE
	 CA3cWe8bHm7YuNGrvFOwUEbyB8XL4oDiJmLEX+Shg0v3jYNijRD6aAfKrDysHxpsZVmvi
	 ekQCXFj7Rx/35HHvVln+d6sUeLvAwqK6n9PoCwk8bvhv4bZzpllE9UpKQ/NSCYYzFSl5z
	 ol5XSPewYPCgp9LQru/NgKmJc/bDempfdtIxlsKuAh0Aub4Im6IFK3nmGNTv4+WAcOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufsaoO7l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.66
Received: from mail-ot1-f66.google.com (mail-ot1-f66.google.com [209.85.210.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290AE606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:26:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290AE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufsaoO7l
Received: by mail-ot1-f66.google.com with SMTP id 46e09a7af769-86103aaac12so1100304a34.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:26:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796376364; cv=none;
        d=google.com; s=arc-20260327;
        b=cQc4L2F8E63IT2/md/r5JnjfvM1784BxB+tc5fdZemWgNI/ka+2zS5NAHMbt9bSO4q
         850DpvVPMCACVtnak3nLf/pxIFzLZcGcMThZpfGW9fPWfebY427v4fY9q6lpX6Bh99j8
         YoLLBjBlizC1qI3EC9ed/Ajk9NOgr2LC+sbQFheLVaqqqbF957kPwWsvrnNqV1EpgUFi
         jVscovzcTWEkv+G5f/xFOWPrXPLp2j5IwYzpeCE/IulP69x2ITQbDOLSpyb7nF3q735Y
         ztbPp1bdT5+n5st4Pc4zUNbnWNC4Z+10LE8SHy8GG2KDuo0xoGvIWNB8JMPktfX94+5A
         q7BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
        fh=p/FhFu70J4i68UfgALaxZ1XyLJCV6tnihcQXFmXaCoA=;
        b=lYHZNuLLE/R+5hf0Jyku0KYt1Y2jKvUCSFg7VtM1FTlC+OMXV80G4ZydEQnmOnJ06v
         7EgJnyvwTsUCSP9DichNnsRIhReBsAUV2jrARhMC2H2OMbghgMjnlGsJKGux5QT3Z8GI
         fqdTGWkytvtLXeEoz7GhSBqo4uZsUT2PXoV3Nx1ukvqYMp3bUy/aUm7s7ie5RW+6FrRr
         LULtNkLaEHyLxnKI+4ThW/DBM6Qq4eK8TWnwOGDjC1jaAE+kAD+2LkkJe25ZJweJ1F8t
         0IcQICuv/B45EKyPxce6LSTUxEs1KWMfZSM4rdOki4HKaADNt06EKQc95kcsfCWy+zNE
         Xbsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796376364; x=1796981164; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
        b=ufsaoO7lo1UQEmHv4koB9+hJUgAafzShrntbWW+5xvnogosb4r+dri6GHlUVJr87rc
         ty0C+6ji7/yIgdKO8lxO05Eyl+a9vF4RA1iDaCnQdVejhdOrLxzoGjq5+2hv8YHnRGrB
         RrYCZqT+GbakEdBNZDQRNXNrY9bjAol671nAChgWBOeVLCB5+ppSlh/TYGa8FAw7Byco
         vd8jmz4tcnPiLFZZ51UE0xpbRhRjhj2FXns8ldch8KNubotPFmldm19BqPoQgRqanubL
         TIjgSlwnTLr8KMw8r6V5ewwowVrdP67qk1/Hhpbjurhye7OiAmYpJDDO3DEyBitCnEw9
         OjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796376364; x=1796981164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E7ElazFIUZAVDcdRY8grL18/Kuuspdnlmvb6MBdrYAo=;
        b=b8Gy1hAX+aUTdVjax20qm/jJFPH6JI+G9v+PkTsJD251TgZZJEkd623td5T/nFCFPT
         zfJqpIw28LSqa2xnzaeXUY3KcNHKe0j9Jhd9tlQu48JP6fitiy4+2Bm9HuSUDVH/kqcL
         LOtsR0noOoXHH7HLNB6y6FCfK2NOgk2VqEWfV5fhIuBwEz3o9Yy3aU+UjwEJkoYDmaqE
         0r/dWqXzq1/gZG8v3ShFsw1cCe5TVRXqTQGlxywzyt3LhjhwxbVV91DO/fvJMTne5ViP
         GjsyJJSSmJZH5vV5BAsnmn/xKnMsXgkjxWb52zZuwb7EjU+w8JME4MgeUIDGxAxFsHQU
         hixw==
X-Forwarded-Encrypted: i=1; AL+hErEG7+ZvDqujGVm1RG5S/cyH+fpHYMFIiBe3e0/xQm7ENZEOtauatNOPu3z9uXVLC3nAlRQ5o2olYgEpWVQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jzv3Ns2eZCPqCh6giO84zAbu+gNI+awoxEiaPdKaQvQMdTnnD
	R08KzTIIyYmdeC4NQe08cGkMRxhmxTMfUPAkRW9+xrjewJwVPvD0jPNYpkIqqCQB8WMc2dMd53L
	UjC/m1WNBpdHoh5yb0CtuIKQP7HCqeT8=
X-Gm-Gg: AZFdTZd01LzP0PENtfyqdKrBe6bN+r+clrq5Nw0VJLYD+1AlTMPzvMrFsP9Dz6j/52U
	6nw5gu6kzr03GvaByF4zedpQk54qybvKh/U0Dejl3w7l0Q/7C8FPZrZvPlNANyCEw2jV6dx46Nx
	HBgSMvjS4Zrx8DS6//mBdh4pxita5FYTu1r2+u0h88YQ3AVO43AejIQPwfxZhVJL9MUHgEE1Zd6
	+34FhDWVYRW2coXqZcgkQbd1MFp9Kq5vRarS4WVXabzDwWfTfnSa2s5LMAVwik/pqpbmoyEjtjY
	K18OZ2APMB/x3yKlbLqZwj/zR7tGuBD9SAVbWWNh5l/OLYfa4lbClAfCdUnGRrmUVRGd0HTO8jg
	JcBtUm5EZRhthBYyoRDh39RI80yD6zny2S+xhe/elRW+sZxZesTEG2MpaSF2dQFDclin6jbYJDh
	UyHej/yZB5uCyaDWFu2jK1WnbJng/bZzu36F+US18fTm647tdnWIY6
X-Received: by 2002:a05:6820:8118:b0:71b:22a7:b096 with SMTP id
 006d021491bc7-71bdf683e24mr3622234eaf.24.1796376363812; Fri, 04 Dec 2026
 01:26:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112214303.16198-1-dennylin0707@gmail.com> <CAGEkeHe7Vsqrze1oxA-L0urvOwAx0w-FVsAJ__LMRBJbujwmSQ@mail.gmail.com>
In-Reply-To: <CAGEkeHe7Vsqrze1oxA-L0urvOwAx0w-FVsAJ__LMRBJbujwmSQ@mail.gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 01:25:51 -0800
X-Gm-Features: Aa3M54ozSY45d0Dv6wf4DFfPs9JKka1pVFXw8S0FSEy5tcxOVTqNFLHCGPzxM6Y
Message-ID: <CAGEkeHfVDCNoQh9TGPDMryY6Jd_wwMk11APekR1iWBCGEwT-PQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] f2fs: require write permission for ioctls that
 change per-file state
To: jaegeuk@kernel.org, chao@kernel.org
Cc: daehojeong@google.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 12, 2026 at 1:42 PM Hungyu Lin <dennylin0707@gmail.com> wrote:
> F2FS_IOC_SET_PIN_FILE, F2FS_IOC_RELEASE_COMPRESS_BLOCKS,
> F2FS_IOC_RESERVE_COMPRESS_BLOCKS and F2FS_IOC_IO_PRIO change the state
> of the inode behind the file descriptor without checking who the
> caller is, so any user who can open a file read-only can change that
> state. Each patch requires write permission on the inode in one of
> these ioctls.

Chao, gentle ping. v2 uses the inode_permission(..., MAY_WRITE) check
you suggested on v1 and splits the fix into one patch per ioctl. Could
you take a look?

Thanks,
Hungyu
