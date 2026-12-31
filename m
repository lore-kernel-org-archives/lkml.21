Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712585;
	b=smuYhHgm8RSgFaP0e9PExqb9rGSzsIdCTrJSkAQs8ecChzvNzjoSFf1i4IHlkYu19+s4
	 3vjxvdSwtrq3fNTdjrIXGfy8gz6XzLta9HMHYOD2gzpeyV6TQQ1AvhGyT+Ql6ULtWipJ1
	 4h/PUfil8x8JWKRboJHagsI/5jDtnSsu49tMZhqrAw1s04tLifPte+LUqxO8O7Gp9JPaP
	 GgFCp6OQ1Lr1x8DE0nFKdALwWgzMldbrKIOLvPuaLnLMRjm4LGiYnVOlHqTWduZIWlGaC
	 83/yAnqxaYVSABjK2pNIad7YYKHoJYUWqHMG/FfYegt17oEMUO0s1FhOWxOMbbbBFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XLn1jTkz1NWFf+RZ3U3Ztp184g4QiwD4pszcAxk+KP8=;
	b=fMNyAcZYQfBrL9Sc5lFpqBm5uWL9rMbRk7Zi7OAwaKk50PswugfIMLuIr5Ol2JP2CEVe
	 c00ppWUG3kNlpR3ukc6WsLw3BS1GQwwIcr/67e7xdQCcQtXAzQ3v/wNwOPJnL8dXtWY/f
	 Gew53hR0giYgG7rgGUR/LFRFORcvj86y5FtGMccZHGVLUFXOoHQmUCSAkhUFafz5hSoU9
	 DYzoJHEYmtkbi14QMwmjzWGbdReyMCIULTkTuu5PsZraWgTOkTWX3rRijSVCt0YTh39XJ
	 9qJdcyIFTdU8ZMI0mMxMQ69T4Iicd7jzfeV9pUbMCyEyT2P4AgYYvN0Qyfqz0rbLEBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Acwucn53;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB50606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Acwucn53
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f82fc810acso6046425ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798712584; x=1799317384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLn1jTkz1NWFf+RZ3U3Ztp184g4QiwD4pszcAxk+KP8=;
        b=Acwucn53xaOAOByD/t07ud54UrKeJpSq927vtzMRUF/NQD7YNcZMYzhSowD/fZeNtE
         SNYGV7O4UPdWQXSkcickLyBz96XpKy/AKTEzxRz+7v5SBVgtfvIkGE6Bbs8swHs8sLz4
         /kRnxkSqW3AwDpIGOaB65SRiUIrhWHMDR39qMIl0NYbWeFoWuRiO4DFPWBFVa7dUa/f3
         6A30d1sokv3kveAHqYtEaWHuA2cX8vMFGd8I/V13w5402yo2Jh6y8BINYo+/4BSsfN/f
         GuDezY6UTu+EPwT8Rh6dlly5wmlXH6rZQPysS2jevUXSPuI7ZnNRZpEM3ZN4/4ox1aWY
         C4nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712584; x=1799317384;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLn1jTkz1NWFf+RZ3U3Ztp184g4QiwD4pszcAxk+KP8=;
        b=Fpknuqip1rxl1pxtoDyGRkgRipBU6OUFiTMm6+upc7t3/1CmGhzz04/KN3fqinzF72
         5wT9HA0RbjzEe8DMKsYPRxc1jsNvwn0r6oc6RwZASB7Pi+EbROK11Kkw4yubR4X19R2E
         2nBY9KRoYa89T0Svy4dzD3e1RXqXn0PnqHHBSYew1ETrDGXiZtskxiGgun1/taQtJlRf
         NOxPct2WfH0NNPVB7fxMNGFCgx9yAriT+eqMJLlUzqR6DsyHifmQKJearChYcjaSLZL0
         PutVBw0fTU1nMrcVk2PvQwu5iVRzPgJ+Ll5y0WqBIpoMkeTe0YfQ8nr82nZ6aCip8io2
         da6Q==
X-Forwarded-Encrypted: i=1; AL+hErFWcwiSENwph3brLCYje3M3AIwH9GATpDH1du7SPPhGb31QoiQYvsunUxDERTHmBkN01u5I4TwC0Dq5z/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4zb3/Si0/qD3d4e1xpe4QU/gFwUW4+Gqvl7jZno9AHs11heHp
	tbR2Y/lCUXLw6cJtRI0Vkd3M4Mp7h76dJF3RZVXyiqS0r5E+XS1Xjic3CN2mQ42b
X-Gm-Gg: AZFdTZeaqHZGXjD+2rUHRfJNZeSWkn7B6om2W0XubCkpcM6HA2w99m5anM396Kieet+
	3xvnsGpUK33gK3bXbKPEGCzxgFtIDQuFyYW0y9jkVBu117mCZO+l8v6uBZL8aVkqNt0/Zvs5ZDS
	oX/DxJ/yVhrNg07Ett2tEjwIBDoxJo/r+EhMyXRHFLQNXBm7jeOCOejIIIV/mxvjnNBM8P761tb
	wZgENXtWzSJhFgOrOniaKsi4WaCZ0zpMyl2jtfoxZx2biH9KFg5rtB8Z4YBgcnEtpZswFxoGkQW
	dJ9CX7OzpgaHKM5YBkW/ZogaclydgZOjUjzsE5RGLiKrIbTx5OYYxVg3e8GBCnNxktTU71uKliu
	w2n3G1q9rAakRiPLNwJ6fXlJmjrT1jJPxKclXOJSv1aaC8zPp3WnDd3T1xLrcdjTcMEw9YZttT8
	XJufJIEqnMx3LCmVYRUYhMF94XZi7RSMI57WcPsY+8e104m0CNKbdHED7tDUkeSwQlYHeEUZJW5
	xfgwFcQVsfJ+hEptorPVkSdtxCaNiCgLBDgMq1ZP4GxIEwhNXRkmnK4qiewOljDhVg9cTk+G1Jh
	Ha+qQ/PiAzp24fRFSz8L6pddxW6erYOaSGPt4sFIgl8GpOD0+Hd/sWfJgfOxchhussnVcWYACml
	R1O8hqmQh+r/oPaxq0yNZjIR1gYQVt1KPIMnyoMhFZdg=
X-Received: by 2002:a17:903:3d10:b0:2f0:7707:227c with SMTP id d9443c01a7336-2f772325c31mr413948065ad.4.1798712584190;
        Thu, 31 Dec 2026 02:23:04 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b814c1e4sm144499355ad.65.2026.12.31.02.23.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:23:03 -0800 (PST)
Message-ID: <b5511139-63d6-4740-afe2-c6927fc5960f@gmail.com>
Date: Thu, 31 Dec 2026 15:52:58 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Subject: Re: [PATCH] drm/xe/userptr: Wait for the deferred TLB invalidation
 before unmapping
To: Matthew Brost <matthew.brost@intel.com>
Cc: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261223-userptr-tlb-wait-v1-1-57cd101144d6@gmail.com>
 <azLBVLRrt9vsInEe@gsse-cloud1.jf.intel.com>
Content-Language: en-US
In-Reply-To: <azLBVLRrt9vsInEe@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Mon, Dec 28, 2026 at 12:06:44PM -0800, Matthew Brost wrote:
> I think 'err = xe_vm_invalidate_vma(vma);' is actually dead code, right?
>
> e.g., We could write this like:
>
> xe_assert(xe, userptr->tlb_inval_submitted);
> xe_tlb_inval_batch_wait(&userptr->inval_batch);

We still need it when pass1 defers on an unsignaled fence.

In that case pass1 sets finish_inuse but doesn't zap the PTEs or
submit a TLB invalidation. xe_vma_userptr_invalidate_finish() then
calls xe_vma_userptr_do_inval() with is_deferred set, so the proposed
assert would fire.

In v2 I wait for the batch if tlb_inval_submitted is set and call
xe_vm_invalidate_vma() otherwise.

Rahul
