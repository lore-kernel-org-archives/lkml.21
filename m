Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205471;
	b=lvkGHqSSwp8I0Xw9ugWVdKVjs1dcj8qTQinR/sVBAqUeMcKsOzFzp62fanu7QFp+0ZCK
	 eHMJKSiFjk8ipwQJTjCJBZz4mm0nJBKuwq1rs5Ej4lDl3cOANj87UIy4WOvMlaH7Qhq+j
	 ofJWdkmd3Wd9Wa7izK1/Tpvw7tLAiSyISa/pcKfIxI6FelBm3/lzCsBRFEK8mVtf2CkJG
	 B7dU8s2ArQl1eYAMq/6Aw5roHrALQCtn+ychJ1ecLnasBzqKQL3bhpb7Gk68Qlchh/fqL
	 pD74FBcNpWPIuxZ4P81b5VLivx07tpq0HLcTEvepztdoFklJjdV1BBKXIDmjJHpjCIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
	b=W3mXRL7UzlaVyPpj7z9bbiqO70WlVpi86/Fwa5XPlt4nktCjL1eF9hieYECt7Z9gmNXf
	 D4ydmAA/5koJPrkSVc5QqltsQx9BwRlnICh0ElQSIqV9GxN2UjJRcHkfJaU/lQ6N/RtCz
	 Ple93zb58yrWcrUyVZwBBnwW1Q45KZCpeHaslQzhl0rK6ZoNZVOzKM2LH93RxRhOhhxKN
	 2skdYUtp2C5r8wVH6fyKhtU6hlCGTnh/ztzvHJsc8HKzbxuM/bVqTJdWN8s1xk8b0tBVJ
	 9VxexunuUzU2hU7fa36CEFpQtXgJQkJ2xV+PcGyk0lof1Q9xbiBsMumzQAHsaAVHjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usUgiiQO;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0AC606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D0AC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usUgiiQO
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8167335f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205469; x=1796810269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=usUgiiQOCEm1NZ7krtkG1M7iKfxXiRPshP2iF0rH9QTTG1ScmvPWuK9B/p7rYrOXAb
         emOyDNJ4WOFHcSN/Xe0MbMAa2S87PpLWj8Ti6OR/zI7fiztZ4fprnjGrubutCrqmHB4R
         waX0LTxy77YbZTL43bsVENpGFtfSaI7redcDS/kfaANXz6p34AaPrApOF96kp9TP7hs1
         rZNd6aKY6MSvvrYcH/ezntedPW6vVli/e7k7jrVvw36F6HwZxAiIoEq/dTNuOLolVH5r
         f27r+33YaqGUfZasY+E6gDghm02O6hHlEVJHQ0IQkFrNrh7ELfIbREcV76G0f81eWoAl
         M/oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205469; x=1796810269;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6VGvhae/fl7pD/HYQcqE25t0PK/Fm/OSuGksc54BM4s=;
        b=SKBUgEfUHQcInOZz9/oDZ1pRIbrv40BxF2123jTDg69t7HMYPkhW8zJ2+gaV/nl/Tz
         oY2cRH3XEGhT4APNupxacAi7/7e2BAl+SZypEy8TXrLz/dIydwOV7ai8Sf1H7qcLQt8I
         PfJuSrbubkUZJ53AZRQ3I4NeSe0SDnBmAuV9ZrgbxVnBywWm5OhrbNi47o9zKX92HCn7
         WXJSulPW2rVehaUkUN647jV8lUUVUZDHgAZgs0vCuvL9+lG6dkdUrlYeiFPfxaj3JXMC
         YZoGxs0mUkHhIICzIzXbccNia6DtEWmsVLmjNP/airnMG+zVGNiTaUwRhDh3VsleuP6Y
         ylGg==
X-Forwarded-Encrypted: i=1; AL+hErE8FAFIUhsdA3SJ51X39IZdDeHQ2hZesFGfoskpQ76MFVgUtmzqWdQgkNCxR0WELelBjpHyEiK+JTBOtZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WZqdtx8/kI6WKXjfBc2dv9p4nO0cTqICjeNG7ij/AMtQz81Rp
	6aS0UHgj56IthW281JcXueFWGMonmbO9iV16ar2WHMzqet3mmZ0trWGp
X-Gm-Gg: AZFdTZfMTQ0xOFAoBsizOVkgy1aB0eapp784HUEFtOBwHGh2DXd7dyPJjQY5XNi2wxX
	JvazmkOVbLhrKsOJtf3TNapBtRAi/OX5o3ATgvIOaLYhF30rhKlIlYhViS1uNk3tO6HZAZK1wZf
	qWZ3Nfd2Xa/JGpfJyX+cuHcJG2u2Sob3y0CN/XFq3Xf970x/Yy0XN+8uCRQGP7lsyGfcfmByiCY
	6Ir4Y1fEEaFYRJrPo7UT6Fusmedq1+amn/0ipe1Mn738/K3Loi54p+Wz3sCkDFv4fcpJQNwR6K6
	NlduS+VtccEF7wZ0BiEOQ+Bv31ioeZ6kklIAy2AEIgA3lLopd1hA2eRcUArYltQVJYcbLgyrOb8
	EJ0Od66IrR09SfhCh3jTj1BI92yaq2A/c1ySH7v93My67zrJJ7mni44wvSTHIIOOH9e5SghQrZE
	//7YkZJggJLfTrigOmB85Htl3BrCFBAvuOYHNuW2GAmwmKcQntQY1MOWt1sH099icESo8vXeJ0g
	xh/G72BT1eSaU4SkRTL8ntQva+GSTO7wr+gLY2QivXe3kQ+9zjtmQeN96XA3zAoGAEU6hUr8fbo
	tLOngV43KsXz4RJO3kwDeZTWGTFFmGCRyxpauzfOBk+/vZiXIZfpBuS3rZ4U1tZM
X-Received: by 2002:a05:6000:27c9:10b0:4af:7577:65b2 with SMTP id ffacd0b85a97d-4cb978d597cmr4161190f8f.52.1796205469299;
        Wed, 02 Dec 2026 01:57:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm74325985f8f.30.2026.12.02.01.57.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:57:48 -0800 (PST)
Date: Wed, 2 Dec 2026 09:57:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: "Nysal Jan K.A." <nysal@linux.ibm.com>, linuxppc-dev@lists.ozlabs.org,
 Jeevitha Palanisamy <jeevitha@linux.ibm.com>, Madhavan Srinivasan
 <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, Nicholas
 Piggin <npiggin@gmail.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
 Shrikanth Hegde <sshegde@linux.ibm.com>, Nathan Chancellor
 <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, Andrew
 Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)"
 <david@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, Andreas Larsson
 <andreas@gaisler.com>, Usama Arif <usama.arif@linux.dev>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev
Subject: Re: [PATCH 1/3] powerpc: Add support for 128-bit cmpxchg
Message-ID: <20261202095747.0009eb79@pumpkin>
In-Reply-To: <82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
References: <20261125174035.1412724-1-nysal@linux.ibm.com>
	<20261125174035.1412724-2-nysal@linux.ibm.com>
	<82516881-5ffa-40f6-9d6a-549fcbb0ab00@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 18:58:11 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Why a memory clobber ? Is it to get a barrier ? Otherwise I see no 
> direct hidden memory modification in the sequence.

I found something horrid during testing:
The compiler (gcc) will spill the value of a memory operand to stack.
So:
long f(long *p)
{
    register long x asm("r3");

    asm( "opcode %[x],%[p]" : [x] "=&r" (x) : [p] "m" (*p));
    return x;
}
compiles to:
f:
        ld 9,0(3)
        std 9,-16(1)
        ori 2,2,0
        opcode 3,-16(1)
        blr
That really isn't what was intended.
(I suspect it can also to the same for an output.)
The only way I can see to avoid that is to explicitly pass the address
in a register and use a memory clobber.

I wonder how much asm assumes a "m" operand references the
'obvious' memory area.

I'm not sure what the 'ori 2,2,0' is for.
I also tried casting the pointer to a struct with a 'char x[]'
member - that generated an ICE when it tried to copy it.
Using volatile makes no difference.

David

