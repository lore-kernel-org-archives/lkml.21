Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455212;
	b=Mr5xHga504psKSXUKYx5cPV6miOadehzHcnTsQFwSlLIA9Rx1rSO2QuT8fpdd1jdIQq6
	 A3aTVDv+kwWzv58Z7eR884cyh2lDEpoGxSfVXb7Ue6YyA/zVqHdqxuHiZXdWw7tRNttT7
	 L9RoL1fc5GErIAxZGbgvaHnx8d1hHBGvhqKsq5fVaI3dQyQ8N/4krBqc+WQtlaVXkzbRT
	 eSbpkY1fi3kOoeNp6PI5/XG87NRKC9pPokGjK5YGuEyYvEKwaT7ggPXSFAN87mtiQGUqr
	 W7zurS11GPPra4j1P6hzjTuncojjJXixnjKkAB9EiIm6Iz4uet5+DwRDDqd2ZRUw4Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=;
	b=wVT7uv6FC3jhyTynmdjAxCOpWzZKqrzHKPycuktsL3cMmMuqdyohbOCsIZ/Po+nS4O6q
	 QNqn8ae07bVN2Jljk/8NP0PnMywuN6OIeQlC0J8ZaPAGljRqKoRuyF7azUNy5IjsZ8WsH
	 ON0aQBfvmXCxYG4DxBE0gZac+r9PM127RQh0/h+dioVfeoAUV7UknudI7BogcY5xJb9qG
	 pBSZUL6F9Q9xpm1OB5vpzA6DZTiUfQDnhn6qGXlyOGz5vJMmhu/lVhpEIncHlPDwjFHFd
	 ST2S/Sb41jOwBrNBrWvPYHI6XSEhbGoFO5IjNleG2wk5Cc3BazII9XmjK9R4PB1Kt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQ+Dp+Yf;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F479606A338
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F479606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQ+Dp+Yf
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f429e7f22eso14695ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797455211; x=1798060011; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=;
        b=qQ+Dp+YfHBoc5YzCbW5Llvc3AfW7n0zgQhBya3ivMslnZEdbll3ogQN0J3/KFIgL0w
         gvBU2etLy9H8+iv20kqKnZaoScxDwIM4ig4QY8fUgqHQyR9xcB+5NYS+rmW+QcbC5DXv
         g6c47n42a54p59rYF4LkaZ6c35pun752w6hCYluKF+smBdv0V7F9GpLlNyQ6qsBqIvlV
         65n3qLxT8YeIn3J5UVKr/qabT5KkZbHRll0yq+miZloB0VIGscOF7uqQPVRjA10FJjeZ
         hHto0pFBNqbO9i4y63b0QNQY/OD36uyY/MCWUXOxgL5m2acfmizSWt1fPVRjWIggh1wE
         B/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455211; x=1798060011;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyHNOV8T4ZI3E8Bmn8CEgmlh6uoADJtxis2ZQX5aSKU=;
        b=dVWt3Ms7CWT+FwvNoM18IkMllJIE3bM6r0748jSXEskL24Hta/AORiawcJ7uKZtUmh
         aJ2JCk1Kjt8DuS59c0+qmybBlymHNL5Gu2V/fKl8NIvDORHmmm/z1MNSr0qr8btfdcZm
         4A/Tmz32q0nMqfD/E8bvNFsVxNrwpm8i5/47pb1LiAaZQ9J18fmisAkpB/BVXNdu8Bgv
         klXYC5UHVM52UsJGuJ+PFdIMwKwwV9wkMSKtJq/mYQcF3G22Pn4kdRJhcqEkRvEzVEE3
         28hJzyuOxrRodS+eF2bvTFhXfkaHoqznCPYIuT3gA1fSp8uIYaO0wayKTo/rWep85akS
         cPYw==
X-Forwarded-Encrypted: i=1; AL+hErHHzrFZCLJBlOUF5cSH8Us3sIn1gufi88GMYoHwr+OTFQMGiNhSwge+jGWUrkPs8n6BO2fTe+tjo2T85q4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSnNBSC/szD89+dvbd1+WY6EF6smVPWge4G+Igxb0iTc0MXbBd
	MfGeUIGlx1vaFXctW9O5mD/A4dEsCOui9Mwd0u/tjAZk1UvVpjBtZgS6Faewfwu0BA==
X-Gm-Gg: AZFdTZcOB6jdGCO8mK9wKWSpAPkWfYDOYBXwOR34GK5Uae54lQb0/KitUFiYEysF5r7
	fIMr39eYixlqpYrsm3TRYR6CoFwD4UooDkwYkiFqAIvRzteoWqiJ18dIXleoeFaiXogz83WKhxu
	/IcMYqn5wuaMp4ELWOXJIA2nK8Y5UXZKoijMKUmmRLX2WcExfMAOk46xUENNOnzSm3kwQu3EGar
	kzBZsvy3iFeW9LbjQhfCs0ECV18CFRyakMDrroD9gNaIKNtt7nfdd2mFRiXZXZLx0iOG1my57xg
	6JA9NZrAkZf0fPwYijcHLbUEltneKjNHQVDnLQ45ula4QXz9A7j6EKjM37V8KSWcBE7zbyIjLs4
	5RARIYEGTiKrQaKrLfIDSQ5+tI9kMGhLJjyAAgH7k85U4LvOiqpaxxoFMEcMGTRbJya2Rz9KUHL
	hQ56HRKcsFy7iFnpxHvCgQCZ78uiYLlukw+SETq0Bk/Ao3qlg2b0gaDaEVtsMWOzVo2ZwCvAHxT
	7sNWMmwtRZ9WUQUzqG+rX6ybIqzgIayZSyrEWAnj/kAhJ9Ekv76vEjo776uNZVwA7EitMIKoJgI
	Hs3WIwSILXpNnEKOLCDUkDJ2U371C37dvpursek7txMm7Sg7Qu8ktctNFPSmurjSis7lnFFOrzE
	z+YiSit5b4IgdsZRy/5oi84w5yRtLDdikVWkHDdNCTUUgdIOdcd9mCC/7ULOMSvmb
X-Received: by 2002:a17:902:f683:b0:2e5:9bdf:6b65 with SMTP id d9443c01a7336-2f53d93da46mr897015ad.0.1797455210832;
        Wed, 16 Dec 2026 13:06:50 -0800 (PST)
Received: from google.com (25.75.145.34.bc.googleusercontent.com. [34.145.75.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c3a3sm6128243b3a.5.2026.12.16.13.06.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:06:50 -0800 (PST)
Date: Wed, 16 Dec 2026 21:06:47 +0000
From: Samiullah Khawaja <skhawaja@google.com>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Pratyush Yadav <pratyush@kernel.org>, David Matlack <dmatlack@google.com>, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] liveupdate: Serialize the number of files using an FLB
Message-ID: <ayL8OcNuyCXTCpuB@google.com>
References: <20261216010411.1220204-1-skhawaja@google.com>
 <ayLgasbsQEZZdj1P@chrisdown.name>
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
In-Reply-To: <ayLgasbsQEZZdj1P@chrisdown.name>

On Wed, Dec 16, 2026 at 07:03:06PM +0000, Chris Down wrote:
>Hi Samiullah,
>
>Thanks, I've reproduced .finish() going AWOL in the next kernel when
>holding liveupdate_flb_get_outgoing() across kexec, and have verified that
>this patch fixes it.

Thanks for testing.
>
>But that said isn't it basically the same in intent as this patch from
>Pasha [0]?

I think that patch is moving the FLB serialization early out of reboot
so it can be done in early freeze, so intent is maybe different. Also I
looked at the code and it seems it is still using the shared count, so
that might not fix it.
>
>Chris
>
>[0]: https://lore.kernel.org/all/20261118212845.2855249-5-pasha.tatashin@soleen.com/

Thanks,
Sami
