Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798567627;
	b=uyW3cEa/17iVIk2ou+bbVgsivBbXOSpqJA0NDB24vvzxUPqiD2QqmnFSpruwC4+Qjz29
	 Czx18D5DVgMuDdBssBuc7xqKEspR+vVrDFv/FSvwAVBUz4Y77WHxjo38karJ8l5YoQ//U
	 OZP5se1QGoFpK7/rZY5WPO6GQfS6Z3+++JFp+dSoUNrfVSaf6gnaKbk1ZI0P0u7dNoagZ
	 YAnLI4gSmfCKcHWr32Dj4boJDYBGc+FxpcI4GYHshcfd7o64NDF3Hve8Vy0PySiicUjH7
	 0p/vkFxETMMSQGRqY+gmGXRPcwmo5P+9t3zJxR/xOt0cFcw5dsWuqsUTurOVtpH2Uaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
	b=apvoKSmqIxNiNagTTNhbkChVeB4k7bomdtwieZVsT7NNPnOW10SHxQ5rpFVOImbmSdUW
	 jNnNDcIybxrCEDz0p16pF2mLQc9dOzFIzeiTfeq/OiDoBpTAf30mzviwuAO7v9j/Alh8c
	 K66UgvHN3AtyqNTpU54pm00RsWaW/NlYLFN3ZczYgeMLuZFsABoeJQhvY24SVRE8Epo+z
	 IGeuDdC0nWV/XZcFaVL5kRtQ2UH9fv4XeB3QI6KuPZrz5QcH8lVqYZ6dY5UoDWg6/pZdq
	 OaU5YAvPlvcE3ySaq36GwLn2ohtF299rh+D6wCY3RS1O5uRugjdvVzFgBGxzpR4ZQYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7pAX9NS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4784C606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4784C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q7pAX9NS
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-7206decfbc3so3707390eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798567626; cv=none;
        d=google.com; s=arc-20260327;
        b=e9UkW3q61jrYXfG5DAC+4SYW7BLm9C9FMZVvWDMGGzztQyxNXDDDcGxCMgzpCwZDla
         JRmMPAbyKTqeaBqoV69o5UZqZUi97DsYpJuLhsNdqrJoNXXxWtsOh6+mYvQ9ANXzbrFl
         9StrSaCUmcHIA9y5o6AQG8HuxOHhD2Lj7NzxewI8EXUn7THIn0NIEBAoIp/y+VEWxFhM
         yevjJB3+dddncU2V4OELR82V3kianEFLa4qYQrHjmYMzS1Ex4/9XM/dfU2tzloWaJyoy
         HRRAHZnI3JtkmucvSfmGvyICuXGGiS1pOCPxC0kgKokpuZQ3WlEW/MtM8DG2n9i3M98a
         f7YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        fh=cXgbzAOSg9Es7fY7gwwAxjivycEslFsy3u6L6xOHjp0=;
        b=FRfj5YbSQiQ11poTjd7b7IrNS42xQLaKk5lo73i35hM4UV8mPzDBC+Xk0EMzaVFgFM
         wW8zLD1hTkncT6MYAKeShxHLygqsXsE92nnMvEc20ytjUUX0gmfwf+RsquMeI9eHkPlT
         i4nqVlR+sI8xhbEgpjNg5LUlx6G3mUdAufRvWoO5WbER6K4OkXWebSBlPjXWgcmXMLab
         nkNMISwt8UVOk45JNEShp3ipFFgK1AX94Aslmo2UOvQU4TRXxK5D4HvhGlyG5VUrxqTR
         vmN66LDWkognuf9F9QfXwm1XMHLRDzAogFb5LszxIY+IbGxcwXGip3098zHmIZ/yZWbA
         U6Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798567626; x=1799172426; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        b=Q7pAX9NSIrcSPorZULO7Q2gzi5CM0mPsAQLl1nT0bANvVlS88udRt7QeRuixhggNQ8
         RBJgBWLY9FmNb6TrpuF2E3JeLkbzAKxowZf1PDjSYKklBWllrVYWE6KIEyptGT1YDDXx
         p2GhGiq8ZeizAodSKF43SzQCjbcaqo5GqZIU4LzLgq89/VC656OpCFMW4k4bw21ul8NZ
         xWTVY0BlYaqLhohvNfALda/PmK8/4tMgLgvrKi13YE4Znlf/M6eygjG4R9yI7sOAhhKr
         wUuv9P08yjVTWjSkDWbur59eCSSbO8Udg9jTXOEYhzcWuyeF/fxmOacH2NwkhKmZsw2h
         DxyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567626; x=1799172426;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BjA0gvvNSJroCN/q5uzoB6EIk3KeW68+reL76H0Nq7Q=;
        b=DW4tULHmty34Wi0FdVI3xmeoiYVMjyCDveqnGYNFzr9P0p5zSlTnd9tYbXPpvWhoj/
         CJyhd/QRm0srMqDRUm6BocCbSFFaqAZvQ4FNS7NvuMV3g+0Qy9u+ncK7/9Is79Obn2HC
         d/bIXi7AK/mzlNKRG5KZY9WRSsm6C1xIDxukPdtbbLtItS7NdrGm3FP6rbg5UIssN5ht
         oF47cH4X4ehfTwgvdrY6HEB56Di3n+UHoFbE1yzMi+G2LqUz2rGADNIqLmeCIoRJgG1D
         vP7FtLVZ6KFTVNaVLrbyJKDIdy6QhCGG4JghNHr0R+Z8ZRbmBU74Lc5bL6TLydvaNIZt
         i2Lg==
X-Forwarded-Encrypted: i=1; AL+hErFqagpNWiCzXaYdzwUgionGjbPNewK6s9hpDC53mXZUBdPp5okf0nonl4N9Py2w2D8JaSHiaMc4Vg06K9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk+bPRmhKjJ4+mtQLwRPEz4Lu/6rC662zhbaJ0vG5Zx4UP5gXT
	Ik69QC40PhAz2LfcfTNNblMMUHfcPx5r4aLv4n/tNXEmcLHTLOf9v4JE0NzNM07ctjJRM0KDW6B
	893Ch03O3f4wRkzQI+mlD3KmTcK149yF14Kkbqt18
X-Gm-Gg: AZFdTZfAkIz++pvvb5NzQXej5pj+Dk94geLNfvbGufUCSo5BhsD06H4EQYMOQzTsrvg
	ikPJ1/udF3FzlpMLMbDZjpaKtdiH0VWJ4VoEiLXyrU1sDzvkVFkbmlNFVH26ARpE2Tvza1k5X7x
	2XLyxKyMdkeft6BzkavKV5rkIr63EoOn3m7x7ae6orJJhMThzpBzNUOgHcZzPyZxGW0Cq5VDUAt
	5WhnPfZF9rWmIgZVZxJA669uXmIVW7TC+wem23fOLdYmXfkwMN5Xv8Cy0JK8VmkhR+K8vWVlN9T
	fRt1ajarPOn7/s9DTeOniAGXuOwBCJ1lG9nJTmoEH5lqXzymcgc3fM3Tq/miJF3Jx/nYiT6uE2v
	8H4fksrYKAInNjYub4sRyBMKELVDzS9Ym19o4mO3elRAdX5vQzT5O7BGpRWOWN3e6SDYO2lFsNZ
	B0AVTFhjBltKZ6EDkHax0nsPl41P88TgT9STeaP7TVLkb5qY/7koQI+dEI
X-Received: by 2002:a4a:d1e6:0:b0:739:5d3:e85c with SMTP id
 006d021491bc7-73ac720c046mr13321907eaf.76.1798567625591; Tue, 29 Dec 2026
 10:07:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217225428.2470806-1-rathodpriyank@google.com> <20261217225428.2470806-3-rathodpriyank@google.com>
In-Reply-To: <20261217225428.2470806-3-rathodpriyank@google.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Tue, 29 Dec 2026 13:06:53 -0500
X-Gm-Features: Aa3M54r5DEgGNBp6FOtLyazqmgjDcD8aScaYTZgEQL8E-ShqEeDmvnMtIY5mtsE
Message-ID: <CAHYDg1SYQ6kcXEF7hsd3Av4H0hUhT1YZGe_=JTcZ3Kf9bKB+aw@mail.gmail.com>
Subject: Re: [PATCH 2/2] RDMA/irdma: Skip hardware teardown when the PCI
 function is unreachable
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I am not sure if this is the right approach. Can we hold off until
the existing IDPF/IRDMA reset fixes[1] have landed then re-evaluate?
I think most of this would look different on top of them (see below).

A few concerns I have:

- Reads from a device that is gone are expected to return all 1s
  and the driver needs to tolerate that. If a platform turns the
  UR into a fatal error, I don't see how the driver can reliably
  work around that because the device can go away at any point,
  including between our pci_device_is_present() check and the
  MMIO (so all of the checks are inherently racy).
- pci_device_is_present() also returns false in transient cases (RRS
  after a reset, link down during recovery), so "unreachable" can be
  latched for a device that is coming back. I'd rather not have irdma
  infer this from a config read at all.
- This adds ~60 irdma_pci_unreachable()/irdma_latch_pci_unreachable()
  checks across 9 files. That is hard to review and hard to keep
  correct as the driver changes. I'd much rather have a single
  notification from the PCI driver.

Regarding [1]: it adds events from idpf to irdma for reset/removal and
makes the destroy paths wait until the HW is known to be stopped and
then succeed. A function that is gone is the same case, so on top of
that I think this could be reduced to idpf telling irdma that the
device is gone (it is the PCI driver, so it is the one that knows)
instead of irdma probing config space. It would also avoid failing the
destroys with -ENODEV, which leaks the pinned pages for dereg_mr.

Other nits:

- This is a pretty big patch. I think the atomic AH create change
  should be a separate fix (good catch).
- The commit message is more verbose than necessary.

Thanks,
Jake

[1] https://lore.kernel.org/intel-wired-lan/20261214234204.3449583-1-jmoroni@google.com/
