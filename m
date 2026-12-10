Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938108;
	b=WGgNZdTe1MY0ZtoN2PG8PpG0CBBOOTE9x+zboENqOSzb6VkbQBGXvh37ytAKIV61DZqo
	 CttkZy7r8pMnSs8W96DELiU9+1rmC3SWkx6k4qrNQi5S/HJ26vIDxxa7Mm/YmsX1a/uRu
	 J+8RQAJTtKv61Hf940xNgfkXt3SteaYVD7VWcJMQ5/ZL66hWyLxkkURcx0e1hhZ1QePBP
	 6aBx4VuqhMEaKPbPWGcMfIhuVLUFWAhQ6iK7KJzw+ByZYPlkG7De3neOZfzgJd0+mRGu4
	 d4DW62SZXuR/HPOpwFTb2NyoMmRnly+/kvybJcEpAkoNuiUFK/h/0vVC+209KTLeENQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
	b=ylivAI2l+uZmBhZJ3KwLeeny3bwL6C8YBht0HYSCrujNQmA2uGAjp1oHNPSLrU37sZ7U
	 kbYA1AVQBi6bNUpFviTQkm9EtNXUyZ56u1uOP000lg5RBKflyJqckpTZu8siOqynj7HX2
	 Xip0aV1qtbJEpnjrASZbeWyhaJMI8Ccy0tv81MOHnXQeR81qKrxixv48EVnWeeRtFuY+U
	 lhIh/5/udZYrxe5CmM4X4BovSdbArS4q/o9m3LICQiVt3D13IiGz9ay2ALicBOxBya5JD
	 KfCtoXZV3RYYfKZIGXqILwf9z49cYg7K/VP0yixvgjkPFnuMbqWP+xZTEOr8N+u0VRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ib+UWR3i;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB401606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB401606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ib+UWR3i
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so6755ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796938107; x=1797542907; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
        b=Ib+UWR3iMH6xEUsR+yd/uviCT228dRPLwpambBub63X5Ac1o/U9C/6iAEhXwv+ske2
         yy8zFlTterGOlw8xb7Ou0XQRnI6mMGFWIvoBMrMgjEsgQzsZkZDLPk00ZsKNKK5aZycs
         ZI04RtWVQkT/S/oXr2ZIHadhkdk+pYfepaniBMGl8f9NMNJ/5zQswXrVhiXSUOV9ZT8U
         YRNZk2oV2lfZKu4qLOGnqzdNEeRGqLTTcJA6qODaGR2xmJnsP1F04IVJ5uXrE4CVBW/S
         JYtZdecVO40P2eiYFsXOz8LzPMWY76y197acaE768UNP3lWTvXWSArWowqGrqIM0rhia
         LRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938107; x=1797542907;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGLmma7Elsg85AQ4rcV7P/EtqaCxYWlsHkn9fDixFds=;
        b=DVuxgM6Y2nkqFWv4sx8ZgoIpZDSN1LxQ/pi9ZkBBadUzC8s+88g6HQBDn9XO+4ZrE7
         g3tmOvOq1VRtLTolzVLmfa8Um5MIpxHv8ZYejJRC+wRlSGu9SJbJJOC/mj9Ry8xJfQoi
         OoDATOh4n3UQcOCpcySo6zLHOAgD56nn4AnKuXLjxPRobsqxrNx1zf3QqkaCIRLHdrWU
         FI4AKR6rCNdCaHwpJR9Fr0hQoVKtZb4+O3vHtPTnUfPAAdKskaZ2Ds55kSMVsniCKuPk
         KdZhiVlLMS5uw/WPw8llYcYLvqSJOIoeFkb3bpwqWC035KCuZvRr7YyHMNN96jWZZNPW
         f0JQ==
X-Forwarded-Encrypted: i=1; AL+hErG+jEd8wFxOwn3xXm5qrzg2AlAyUcpHPQpHK99qAqtCQ6Vi6N16+g5imep27wPd/bmLEIsyNeVR8eVdva8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpUoLfd/9jlnMtG4uIsN5WrZwTLhPIE1/I9fVe0UnWeODWFrHx
	9XGsGcT2hZ9rEOSlRJJgDPALzsjKy6+XjgdlxObMilqXdmlbxakspvKJHySundOd/w==
X-Gm-Gg: AZFdTZdXWFSpud7s/e57v9lFboP/HHwOs99qH6q5tC+I6UrripUOze522yfrXSFXrFE
	/gPV09rV8KQC8R0kDCf079wVDCs37Ct2m4O+/5SKPFqKq9DS+V18l6j7dtoT82WnOiGfaRyXAw8
	cAMJLXyhKgFI72AgTxSnH3Zm04CU+38Q+BJfIIOI1KO+WxPpSe6ob0cJ+xrfMsJwrQUOSLGvDIV
	IY6vcU5WAxvHHptAVlWPD1TwT39AVkeMP0lTyWiiJfCX9rZKx1xslHOxgE+TveA04tvQ1R4lqrP
	22umTKtVP5o9hJ5cp4fXj771TGihI3AtWWG5+7EArlFJFpcMV21zsTliKOjWZ/rCIE/0l0MG9U1
	3nTs7RhRsNlkw8pMIzM0z5n3JnEGkUIi5JtiQLF+SUBdm7s51/KRlbHNLPdgGv97pDyyqir4IS+
	nuGV3Mg2IeWjtmuOe0MIXMSoxIPP53un6L0mN1eONtSFfV0izYpHbh5Pwhw/W6wMCKMTFmX0bdY
	1rBj6yLYYahtGEfel9dYeUkV1pEO92x15QrJBDcJR/03Ntl8LOb7a8jQJNV+ftbizrdALL5su4b
	xiejPtUARL5aR62aH2tRnqWJblI88kZtKqWylPFAX0YNUiNfRq28SopdNI7sq9DrbCBV/wgPqvh
	85Sjpbh3E5XEkpZ8fXtNJkyhrW05YWPefIORPRfUL9uQ0IBwdUd0KhlhZfrq/rsTQv1DYUA7nRe
	UMdZ0NmdPxfrE+6X698LBgl7+DIRyV35p2WmkF3I6vXJOXTT7dM9vf0zNvfB4CGtZadlej9gciP
	G6oJk6AV2q08mJn0SGDLTVJWoTSGCaK8FqFMoY=
X-Received: by 2002:a17:903:8c8:b0:2ef:d8bd:38fa with SMTP id d9443c01a7336-2f47e23163fmr236685ad.16.1796938106914;
        Thu, 10 Dec 2026 13:28:26 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9556d44sm618629a91.11.2026.12.10.13.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:26 -0800 (PST)
Date: Thu, 10 Dec 2026 21:28:22 +0000
From: Carlos Llamas <cmllamas@google.com>
To: peder.bergan@gmail.com
Cc: Alice Ryhl <aliceryhl@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rust_binder: Reuse the free-index node in the range
 allocator
Message-ID: <axsZdg09sA1OSW30@google.com>
References: <20261129-perf-binder-range-allocator-v2-1-dfb801051c61@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-perf-binder-range-allocator-v2-1-dfb801051c61@gmail.com>

On Sun, Nov 29, 2026 at 07:49:07PM +0100, Peder Bergan via B4 Relay wrote:
> From: Peder Bergan <peder.bergan@gmail.com>
> 
> A tree reservation prepares a spare free-index node so releasing the
> buffer can reinsert the free range without allocating under the
> process spinlock. When the allocator selects a range, it removes and
> frees that range's existing free-index node.
> 
> Keep a mutable cursor at the selected free-index node and remove the
> node through that cursor after finding the corresponding descriptor.
> This avoids searching the free tree again to remove the same node.
> 
> Convert the detached node into an RBTreeNodeReservation and store it
> with the buffer. The release path can initialize the key after
> coalescing the range. This reduces preparation from three fresh node
> allocations to two and avoids one free under the process spinlock
> per successful tree reservation, for both exact fits and splits.
> 
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
> Changes in v2:
> - Run rustfmt on drivers/android/binder/range_alloc/tree.rs.
> - Remove the selected free-index node through the mutable cursor (Alice).
> 
> v1: https://lore.kernel.org/rust-for-linux/20261126-perf-binder-range-allocator-v1-1-7d924585d735@gmail.com/
> 
> OpenAI Codex assisted with coding and testing.
> ---

LGTM, thanks.

Acked-by: Carlos Llamas <cmllamas@google.com>
