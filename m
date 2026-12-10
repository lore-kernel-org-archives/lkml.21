Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796872114;
	b=amwghQsfk0mjUeXMXdeCU5JrqeJtImhsyDa6i8bREqAlx/7DOlU3vbaQYl2JfntefNW6
	 aSYmM3N44+90prD4Px0pLMmSadfkFQSsbTYO2QVmJYG0IS/K4t7mLDxVTlsGq4oIxI5oS
	 aEslXBAwlKvBVnMP5G8izUjPpzYrq8xCm4d5Zql7SF01VkQXlRuW5u7KIGfKfvb9SJVI2
	 lrwLsGEQ+PXilpSLMrhRMG7O5h4FBrbyl/lqNg4VsFUDeRqCuI+0510xFTCnGadC0aFdC
	 fUeWrsQabsfuI3DDVNhEva5bWqo+Ae78ASq9jng7BMAF3HSm59EH/YHffnnn6np7y0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
	b=IvInK0mUhMEkN19SQi9FneLsbUk1FFTF2ZV/hF3P5Z88qWeLhd2vSQtaxpcotSxFHFHt
	 6dgDU3P1Tfdn8o0r2u1l9VRXDDqignb9Q/qM8jAAMYJ7BVksqwwsz0eom6NEOYu3VOIfZ
	 CO8z9I+/omvRifGyWjg0Eris9QwMOFMb3iK/pHq9ZH7X1hy9WMJr39BjJHog/1Q8pp8YG
	 Eubwe9gWW8d4HaN48D00hcnzMOWNdGPu7gGG9P6InqzGxt7iswUzxCLvbEa1NnqqT8WRx
	 lTYqsOZn65jyTaWMkBwVGdU9C2zQTG9TZ6kR1ZvXXc7LU8OhgVOi682ruH5CFsgQPmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110FE606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559e9bf774so26807166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 19:08:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796872101; cv=none;
        d=google.com; s=arc-20260327;
        b=qPXutXiLYxXpoEAHxymFmZWH+3qL6gUrEbD2oEqzFZO/99bwjk/w7OUN+93CN5uEIj
         t8R3vW8JL2qs6+wA26Hn4E1qw8efzDTPkGHWPfmHzn2ADk4HKVk3/fo0em0pVRCq4NvP
         GigKdg5z+JphcptJayIz++rTXL6lTqP6Zku2V9jQErxUQmK+r75RpuLw997mofURtfo8
         1keGiI06wvVey3a4zQmpYF631+fLgjDA6JX8rCiuP3t2P7XMpTX7uAWo1rLckFLHsWZS
         td3qG8bVz0OHzUwE0yJn3VDVIKGbHIMBkl/JYezX1nJ9cDQz9t490bbhjCqKfapvZRL6
         pNbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        fh=biC9mf1c+eXzDNGGlBMmaytymX6d70IfTBQrkqp0uu0=;
        b=RROJOeiVQT6wCj/yUzTN1YLfiBrwcvYFTqawvFo2RY59F7lvjT+fgK4OfiWf3pT26e
         SBZOIhuYgrF8vtjYBYzdDKGCLWYRJbvGzZZ8VlZ3lJUbdkiXTyHbAwQDb5s07PVNvpNz
         TStxkF7Y4RbX8Gshd3JKgljTMU8FxbB8QEf08TQUljIJ34xAt5DAvEuYcEMFmi8dJb0D
         eNDVvBSMnuMmwYMXn56LSPuPqP7cTQq9FMJubbVcvy311HOmBy/4mEqAvWYGZ85HVTJh
         qwoE1u8MBwsF94HEf/HsZSPCMtWVNK5rxwfa7WpsWLeyNqUSHJS2Ywf0Te5rXtDRrgLx
         BGWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796872101; x=1797476901; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        b=BaKwHx9K61jA8P2KREyNBBgw2Ot2MvFiU1/iCvWjjcu4o6IW7rOihd8lSqxnca1m/F
         kQfbZ1mBbf/CM15oN95OEEkx7de2IzUfQoisr1wmMuMY8VEVGlw3aYvPaT+qgVdsNGGH
         ZerazO4iNCR8dDtGV9aPyFj4Hu/bZWfX1m/ACfqYJi7W1aBRAs3Y4wtQEurATk4MHAT1
         a78CPlx80Kdfkq9h+yU2zsMMJ+eapJSaQnZXjcw/4Oh9xjMGY0C3sb55W2bKeoAWMYDQ
         qMspul0R5zvt4gJgjdL3f576f2T4WDLy8jq5WgS5tv3knuCpJL1UfQHSP2SwgXQG5CBV
         m9Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872101; x=1797476901;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r49tpQc4JGpjlPcoGNli0AVNO1iGViL967/6L+jflXE=;
        b=FUokm6273YtvmpxjuXhUkbuFT9rJBzy4XJKVk/PGSaxFqDQT7JKffaW58mbm10xfTy
         hq/KRVNlPmSySeDAkKlSuZeerO/NJaF7k4ulPTEsHTugSBZw4mLL84rxLLZvGDnfnNwL
         IgAsH6eOw+KVr1V6yUue4KE/PkLTSWQf0/LP/0bWx/fffS/qz9WL4mZuCq5IQrLzPY21
         1mWh0G8VXj9DD6sq9gkONthuhaVoaksyZOOT3pYWXMkGr2r0d6BxjkNz/opT4ENyxyJh
         ILJ94xc1JWQ2vsZvDk7WaQzrIPHR28ASWaPKzaLQiD5K+Pl7zAbiXd+WN7dmd5z4A5u9
         lm5g==
X-Forwarded-Encrypted: i=1; AL+hErGFntMXTfJOVbS7mM3E2NTrnyKuiIj0fleLbUoAtTFsriqVUwlvTbVvMBUPL+2p2VGlWEqOY5Gb/V5BEfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMrJiDa0qF+Lg2x4U0auQUiOcNUyEe1MRLkaW7NOd4q5DsKqHO
	RpcT8UYhPB8yBGSPrUQDpEygcq3EJ2ATTFFWLmGw4Ehd5ew579j+zUdE0FCgCtz+3vndY4t2byY
	JMR1IXW/REtVrFvwAr3pX9ICwxqQyjBdclFbT79J8bw==
X-Gm-Gg: AZFdTZfV7PreEuv5pcH19+4ZPSpzVBEl1caNHNWbcewqOyesm9bD/uX70kdRgZ+mLF3
	nH/B/AChffq8Un1Afe/0ySqoAVGJZ1/I1D8yOrmKeBvbgM6dl4muJcq13dAGPWtZ0nKC9nOlhrA
	D+5egSnc3E75G6xroPgGpzdQrcKdpe4+ijWWF01pYrUvGDNG2YrLZEVKHfIA8VkpkSwMAyf9ZLh
	IwAP0sdEnpf4HenXMDYLVAGUqTIsdsfINFlgD/t1BTgM2pzrMGiscp6Zr5qKT+v7p/hOpi1fs2r
	PMN6/rHVKOSW46QOXmEZNSk+pBC4TvGkRP5vm5y8iqmCP8zAgz7raH7xGF33qYOr1hBlcTO8FRl
	IAZh+5ivnDR3JRQm/SnhOAYDUQEp2KKMuCkOV83LedQeQUXdta01QyJcp5xc1JS1jQSfSQHqQEh
	RMGLhwnzbwsPuglC/F9Sdbnbpe4dU=
X-Received: by 2002:a17:907:3f8c:b0:c51:5589:355f with SMTP id
 a640c23a62f3a-c5595cf161fmr390955166b.5.1796872101268; Wed, 09 Dec 2026
 19:08:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-libceph-upmap-primary-v2-0-8a15d2fc7318@clyso.com> <20261209183557.2791871-1-amarkuze@redhat.com>
In-Reply-To: <20261209183557.2791871-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 10 Dec 2026 04:08:10 +0100
X-Gm-Features: Aa3M54rdKpZzMWbXoYIqwADPNZvQnxU5MW2G2sCly3uxCFYgIbuihdmOiHm0evU
Message-ID: <CAOJNxR+=iVazB7ycTtnBAAkgVpU+hFkEPJ0QTjM4QyN0qGG9PA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] libceph: support pg_upmap_primary (the read balancer)
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, Dec 9, 2026 at 18:35 Alex Markuze <amarkuze@redhat.com> wrote:
> I'd expect the client to wait until it has installed the full map
> before reporting the pool missing. I'd be interested in how you see
> that case fitting into the pause you describe.

You are right, and it is not limited to new pools: the epoch is bumped
before new_pools is decoded, and __decode_pools() drops a pool whose
entry fails to decode, so a failed change to an existing pool makes it
look deleted at the epoch the monitor reports as the latest.  With v2
I reproduced it on krbd: writes got EIO, reads returned zeroes, the
header watch was lost, and mapping another image failed with "pool
does not exist".

In v3 nothing is decided about a missing pool while the map is
invalid: the pool checks wait for the full map, such requests stay
linked to the homeless OSD so they are scanned again, and
ceph_wait_for_latest_osdmap() waits for the full map too.  All of the
above then complete correctly once the full map is installed, and a
really deleted pool still fails with ENOENT right away.

v3 also stops taking an older full map or the FULL flags of the
invalid map while it waits, and adds a fix for osdmap_set_max_osd()
leaving the OSD arrays shorter than max_osd on -ENOMEM.

Thanks,
Xiubo
