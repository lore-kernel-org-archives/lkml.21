Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=YgklXrDGNMscaK++XGmYy6mdakkdgcNFCugETd391+dBTnpgVSXw1raeLmV4xU3z6uky
	 Y3tfExlA8/ClMfCrqqlUn7yVCYohxvyr9DVK03CwYz0fd4qXvHUMf+GCcY4wZaqaNRoZy
	 ubUmKWQTJti8xD5c5KAuud/LPpQXnt98omb2RMXguv+fRvVXLq0lT3yGOim4dY6CxQYnB
	 TK2mQ6oaVHVoLyH/o5OQxvsdNG5MTgWk3NmG5IMBXSj0M1EJvnp3hezEwFKJndwsaxScF
	 jzVxJTENhhBN/j5hzCkIWxcGynYtlUYifbePdmS/X/HN8nS0nB4fzPYUctHXAxCMInw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=gDKNHHm3swKeHQnFLiUGEVzK7e9wjpGcJvusViCCnNKbgqYB3vklH8OiZfjhPR0iqySI
	 dTXtATx4Mym+yLy6i0pQOXoiMq3dAM6dCHpR+Bd8Lo/RBrvSXE3NBliIcmbr0bT99Ccgl
	 NdowjxtNX3UEB0cqBSJLbI4iIsTIg8PY93rZ9qQmosKaNVCKLluYckPVlEzt4Hxc6R2Rf
	 dAhCIVpDhVd2rbL5AVUn5CbjgCw9RqUqWM+S/lws4PdFVNoIBqJLDxMsih6x+jiwtzeRF
	 fcDX1ur5WlXMt3cpAYGouJfR5g0fIA4aD5ydjt90a4FDYryTPp2rCHX1Z+4KBQw/JHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BF7606A32A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BF7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5126505cb3so1804304666b.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=Ly0Age8thXKfLWMn3u0PcAiplWCumuScV5y4KTKIGe9EWDNMOKmH24HN0fOXdM3i29
         i827Cy7Xx6Hs64ktgxU7diYFMmVFH0aFI/pUMfQkpdTC80NiQ/eE4ZjM/PAbpRAsZf6o
         zWvAANnFzuJVHoqC6c4jcJvUkPVa7C0uX4ntT5OyHTOMqoP1NYJyeVVf8RCQha+fYLw9
         rDDqmeCIP5NtwEVVCzpMp16OBLf8wvxCI+8ciHjfryGBlqX31I2GMWxWwFVRsiYiXOQj
         i1imcf1E8emuZSrXQOETsZji3D1IuwsfP4VyviZKE8Qlpei9dnFs0VbqWfBhqhmOu1ar
         MTGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=Qf7U2tWWEvY+CBpWdjj6MAjmVlsXX6zACpUvdMZt1ec=;
        b=X5xc23+ky4NXOefFADnzCRrdap0Db3u01Yok2txDhprR6HDvHsRHuBwnw2b/nOIY2N
         Y6eedBTMCwTZYsn3t0mtZLGXK51KEJTZWRz+L0p9FSIUdml8N19neLXDBhRJVZ0LvSbI
         tTsaf0yN+kbs90nQJ/0zbuPPboAYhcF956wXjgDnylxdzre/jBK4NMcM0AW6+2zkfhg2
         pN55m0yGBwWYRacB79Nr+29B9Yw1yif/PjQCtS8KEo5yhbz/GGfnm4jvWqVYl/DFOMAL
         3F6SvIsm53b9VJNhSeSseZLiAJ0BisCoNpM9I11gLnAnW2kBbZECV2LDSPe2+l/N0rXZ
         Xtzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=ZQwyxt4xCa50Bb6SrWyFt3rizvVKDk2hqukmBJAvIRgnG/1g3eElSO5OVmZkBb6YGq
         4lieY2ugdRQjfp06Q+vekQz2rD2rFUhs0itZxfHZ8KmpbgwOIlOuOyBQUOAqb6Nsbhdx
         79s6P1SxsB9teRAK0HCjyVllSkN89hfUAKzsimthsa9xF8kGCizhRlCafeJlf44tEcKT
         rn9Bm8xa1YFIL5kpPojrA1vxeCqRgoCGAppIhxdtFMndzOmOBHAPZqQ0+BEH3zvxgrZi
         67LufVNiQd4/mIl7nSWdxtUCGHvJwzXjpaf5lvtIRfTfBmzJd7ApNqNl84P2SPLK4usm
         zLJw==
X-Forwarded-Encrypted: i=1; AL+hErF4DAAu9qsTabSGMjwVhWaAB10AuMSumYOMldjqMNprMygv8YVI3HQZ+5H5z7UPi2QwWuRMRM5E2SH6rH8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zWYDvRcntuto/L8onU47XWqhCQ25ANq3fikPoTtqZvAStgS7T
	b6AwZ5ZQkuXgdvUR5y/tTYH8bUTewciujJcSM27OKNI+viupFYSGTXhaNkcfL3GvZG6XkrPGbug
	OZE/lVRba2iU/boU0PofnwFSvdbTrK4R19T8V4Ncj
X-Gm-Gg: AZFdTZejyNVxyoaetygAG4W1K6l8VnwcnvQHqtWg/gc7jEyifZ35P61bQDJFdeOH/C9
	SWg/nA+fduyfmPXl+gmpJCk6Hoc1owJacVpdTzTVEZdV+mqsLJEGkXv5WpS6v/cH70tjUOaIreu
	d06KDv/N8K1sld2FQwOFaK3v4+hWEQajWiNveNEa410u+EVeMuwfe8lJc2S2XydV/lDRmNn3QG6
	Tp3zsMNIvM3+pmNzEsH0AVeKYp6HSI43pdefy6FrxRwZi8fkykur9DGIhYoAbXoIknIL5sUIUQh
	++wvE10jKVTN+BjvUHWGdz+eL8X6PPy05KzvfvGFLUJn+DA0BUQ1HtzNTdBjdjg0BZnewKWXyb3
	D24Z1gELaQkVlYhtg62EUMQztk215aBbGr+sSY5on9/Ah5XhEsc6jRtEunRZ+7J2ctnzM48ZLu4
	HcgNetxwCY+psB3jx6X0a0nub2ndRanhCG1vRGqK5GLKuhKW6VoYPXmr7KPLwevIaDynWbkCU5w
	HvxXATO+jvaTeFO4lZkx885ZHkiiw==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
