Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797545102;
	b=yA61cg2gEZljBDWJgFQBU7/hnx8Z0cma7rzEpGcGuhlX0VcUybsjwpbk0BLfEBOwFAJZ
	 RwEEt7r0VtkZ0nKsht8K70LD/pVfdqwCHJ+lZhw9XH1DET3w98Y+jcVpX42YLk5o6rYgy
	 2XK3jx5rAsKa90efuCsdmzDDL7A7B0b8lHu1AjRaPAiOr24pV4KkjHaemVHDIIqeJ7+G5
	 UtitTL4ik7I8H6dETQlkLSAiaZbdoYCqoFM16RZju2177O7mYMPyNSuJkbJelFl1OcF+P
	 SdKaY8221fW8MQuVsaDCrRRFmR/c/eFvENyDPN3PViGck4af/0xbO2oxvg0omDJrMdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
	b=YeQN0mnbuIndjQ8sweqvppAXwr/CvH6bkg5rFSzLL5j/+V3ELOfgnEernYkJ33TH7WU7
	 4OGHeAF2b3IdgKY5W5+9eNgp4xfsnLUiRXo96kEWI0PYhqBu0gHGDi0Bl5qffVrejwf8F
	 KaVQjQ/Qj6XI2Ncltz+22V/IArMkUiVGQQ9I5ksxK05SAAiv2HrUC/1lCQs8A97T1co0a
	 TRQpBfpulVjdQFqF4LKI31iyssfIkqHnmhQYXYmCVu2VfQsUZ9TvVd5vlGS6l0WBZqoHq
	 Sgl0bQirEbqWZn44eJGHp4Cvigi5zmfNLxJJGzcmDYaTAVBFqtzG79f0ijfUiHflWVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Z/z+btr6";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A99606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A99606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z/z+btr6
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so709235a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797545101; x=1798149901; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=Z/z+btr62D60nC42d6Pd90hXDHXhNIbBPn4HOnbItUrrnYC3aSokue3v6rCAdp4Jmc
         olG3GjGXkKepgKsbmcfqsIyyKkdz/VgIYdvrF8D1EKhSrCNml3I/hjkgh4EsmSY5LB1g
         NF7oSRq17b99ddKjVNo/QGpudAPVV9CIITdBpAPMCbid9nKMpKCu64E24gwVC7yIkBGY
         Cv07HrvN30rzoBZuecCxHxknU/KefwP+Yqnn/JSJToz4k0KkZoIBTywPANCGAAAjIDbt
         /ikZDfx1DWBpcgEh5YKV57FS1qUVe0jycE0KQHFaMXYgDO/aH8ey/OA7HfBVFzH5BON0
         PGbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545101; x=1798149901;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puS/+yXvDREdIdWQbGyCqs3qwIE9xovpswT/98D5Sm4=;
        b=Qy+OQ0RTGEY+s9NrUiIjuswS32DPCqhdlSohMi2nHFcP7eDWghd61A8bBTpKLOD9za
         8ewZRRn7Iuhl4hO+hj2anfoDDjrE3iNb51+bhrF5awHF7O0X+IM3p21DuGjYd2RI42pe
         bHuhv29gEQARe2xe3s8QZjJZXrdrCszEZDgxYfVTRX8VxCoI9ZWbkDGEU69rLoDqXQey
         BGfoTC9RTioEPPtQfqomLtrv1pDd3IBLPrLJi2a87c89ZdqC3nfeCjoGOitHTukbexus
         WGPrnUt1IY4im1DIhtleDrmLitfHim51emJ/y6yEOd0m4LpuU4r7bubtQSBFjXQxhbX2
         yVlw==
X-Gm-Message-State: AB4q+uFOuAm+vXM0c8ZkDDS0r6lm2xvxy5ULBpQaReIREQrZ7MalKWxZ
	UjbJyHYIM7sRx5jtD/APKUrZQ9ebqmoXFz7TfLFgmdgdGRCI/OTSYq8YgbIjXVUDag==
X-Gm-Gg: AZFdTZeqUhu5JlY8UTywvPDVaBrH059IJu2sd8+I1ag6xXsz9Dhp9B1ko6UNq6RhwX4
	IPiWNpKyejifn33+cUsWDaHxmp/CBaSoijUjzs+Vui+VHI7ktIkdWsHr/FiUn055fh97huoVDUd
	2khHta27gZBmFemkzN4pEUXlvXQsdlbACukc+txt4+vGNcEmtViZmL0JKvAjaUbqlSZLlLWGe5I
	Yx+pnVK3CuBhUEUusrdreMdkF0nYxg+/DOBE++9FKZBUHWxXt0zfH3I0QxRHkhUhBP8b8vhIRK0
	UFcSQPZkwcDOtL84L7J/MNXSMID2+KMd8Xy0LABN+S/dFOQNCR/2fCPa2dlxel0DwcSC7O5i8m5
	sJcxw13qvnK26NMZc7E/TdJFsJCHbX7noAKUbtcXKzDmWykAWS6xe0jWFHiQ/baGwnoVQGNrk01
	644hoT68DBGt3J+VEAtFwgWHu96vk8WjU8lPw5lOYBf6ogX59TiKCvoKyb7VJQnz4spDWBEiA7f
	PbG1hvIagX6iCYg2zJ4hf+ITbDJWbhkyr4uleoDAacROSXFpobjOY5ivzZ1U87EVwevPummNL0f
	CI1M9wusU6PBIioOR1NppvvBNRdJBr2x5EP16l4+J3QNIJq5dqoScu4NRMxxACsx09LsKn5tSUy
	hZdfnqKjK1bbOna0TlwwVnb54QTqWoJIZLK4Q
X-Received: by 2002:a05:6a21:8b0b:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-429e301af8dmr3451732637.0.1797545100796;
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
Received: from localhost (192.150.203.35.bc.googleusercontent.com. [35.203.150.192])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm692360a12.8.2026.12.17.14.04.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:05:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:04:59 -0800
Message-Id: <DNNCK2PV921P.2YTQQAOX6VEWX@google.com>
Cc: <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>
Subject: Re: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: "David Matlack" <dmatlack@google.com>
To: "Vipin Sharma" <vipinsh@google.com>, "David Matlack"
 <dmatlack@google.com>, "Alex Williamson" <alex@shazbot.org>, "Shuah Khan"
 <shuah@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
X-Mailer: aerc 0.21.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>

On Mon Dec 14, 2026 at 11:06 AM PST, Vipin Sharma wrote:
> Add kselftest kernel config fragments for VFIO selftests and document
> how to merge them into a kernel .config. Having these fragments in place
> also gives upcoming VFIO selftests with extra Kconfig requirements --
> such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
> CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
> silently skip.

> Vipin Sharma (2):
>       vfio: selftests: Add kernel config fragments
>       vfio: selftests: Document kernel configuration fragments

Thanks!

Reviewed-by: David Matlack <dmatlack@google.com>

Some more things we could do to make VFIO selftests easier to run would
be to handle the vfio-pci module parameters, e.g.:

 - Make vfio_pci.disable_denylist writable from userspace.
 - Have setup.sh enable vfio_pci.disable_denylist and
   vfio_pci.enable_sriov automatically, and cleanup.sh restore them back
   to their original values.
