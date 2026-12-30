Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657937;
	b=XhvCgy4K0cKEjJAdv+Ercjp3lwYm/0F68302bWJztzjlBBYWs0DHXyP63CgwhkJa7u0g
	 NqOOS4IlmRxMea5oZKkbfSN+PidTJszIHSz1xQbalEaLhrjFKQLl1rRuGBxp1AyZLJ9i/
	 n6CUOyDsXg/k+KmjyaFRQFzOmLJTlWO81bNs42t9AL/Sz+Z/8ZSy7lRivNVysXWiQLNq/
	 zojqwoFhq43XEsD7aZu9PEfMe1RfMOMRg3jAxgEMlo5yuwnvMfJE17WUOFvNEH4ILGSw5
	 Ai7sJTQ9HYBmdU6aB2xcdYiaYk13kZ6HgBbzF8iMPh+ZIq/IokmQxb3+Tpj0H5wY47Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
	b=hBd6Sm38uimSR2zXTNwsQ2mi2p6EjkABbHfg+cxIxx3xF9nTTKgcXcgQgNJYctEwGEqU
	 Kzpl+RnATKI/COh4R4cRLH8VapUKyyNYzJNxM1sloYVUPzHv9cSprP7yZiJpKKPqFxyCP
	 1ssfXG/0MY8YCVbvhm8eMP01zBJz3rf8wr9sTRZtUiW2IsTyHLCN9OqihQH0oOyr33ybV
	 2DNTzFAgn2peA4Rgv7FztsiVIjTiWTuIfU21YqaaA6o6BgyDd8RrjUHJ0SFtQyE9Lkmsy
	 gr1z0nbTrPDMblJovq67FSQG7t8KPiA3+7N5r3xJM0aqgauDpuMk7pBwKCtiZbUEuQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2CB606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2CB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IH60zhtE
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso2907329f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 11:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798657935; x=1799262735; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=IH60zhtE+vJywn/Wh82KUowNGWGyi3VkHeLiJW2TQ9cC2pO9OaULhZHi7eqVy7cwcH
         JGEuTCU6lNaM9g9EbkpEkeL3hPb/wgPsVOA/MmCw6xn8SXpKL/BU9V9X3x5Q7Rb30A2j
         Vb/lJ/ghhtpgKEvdoIaO4rdfEdypokIP8hB/nAUZdKDd22dMFxkokkyWjYBE6EFzZIx9
         v+RGfEmO7dj7xUPOMyBFB5Bzat06/FyummqrwZwFAe+SSWhDbAhxmv6GPgaPZGvnbMqd
         wnPhp/99NfBj9b1DPBTW7wPss4QI50w3z0/8rQrrREsR6W2xpCBzrJRfkOsZtChA70if
         saWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657935; x=1799262735;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1PfEuSKFSMGvyBXlIBv5gF/vMw33eNx5D86J6F9tJ/k=;
        b=HbVzwDsLYfI8Z7aPMiflP4Ce2rH3OW5UDTMST2b9iui/cHU5u/eSLwBp4D/QdkGzPg
         4R3Lx7XmF0lQO7L8qzNt/vMMRGJZ9oRVkjAeSmddW+0j3abjxTb2kf1QVgBDfo6QPHnY
         lM1s+Pq3EpKdFVew6LdHw6+9hK+ZFCsgWrGOo92bI5XxWv5as2bnfO5gfUvvxEGHYoRW
         feg8UJ+oOsitk5zxTSTCcCeV7DYfqJUNhPTC0VSCAGuEXUbLaoWZlA8H2z302Il2kyPF
         qbdl57UOwdkqd7BcwrlXxtD4A7oAA8mjMhTcFJctjAPbahzKZBzkTktaTkAZ1+qOFpy9
         XG0A==
X-Forwarded-Encrypted: i=1; AL+hErE5w2PfRZ0RvfEVT7XabzGB0+dE065pEde6H5JYvDanuMNgg0Uvi3nMou0ityXzsSUUrNvt4nurC3dT4dw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaTwV4Nm2exUyePqN7NHRv4KJ4Fg7ug0ab91mRDivq/Dk87zpf
	qWN6+p1mzHteoShDK/UcgCTRQctp4F6WIztI0uR7AK6km/o9+6X1A00K
X-Gm-Gg: AZFdTZcxWhKlNZc2jsg/E7gdF7kWH9a7Kgdm9Jm1LZPCrmQIxZcNH/YWaFQ6RyMiA1c
	H2OkCOGhfT2NjUe8NkZqQnY/dce1TGhmuMUY28zGAhTMBpMmKSfi50bcAcLliQo4MKV1q7PqHBr
	NQ4Fa6cSGUgZ78HNAg/bbrelbuELokj2h2VWup1BnsCMqgN1m2Cd81tkuf8DY0qXp+B1JQzYDRm
	qZfBsbrwM1Ztj++meFsWwZ1nwfqWq5OhE9xtI7BdLQ211PFzJTk7TQIzrq5IPK81c/lShjrLHx/
	pJBHx3F1j8xFJt04MhpYke+4kgXKKnsIIR1XdWuIh3Rf6omx6lPbP7dPv441olTDZcpBP0fMdpG
	Qk5IcP4R/H8MP2y3HbeMmQS7cBqp6/68WiPjLiKIWVxWWvjFJ6Fj0FKh6Nb8jusNSfPVsmBHTaX
	VXK2hdPvP7MBe+ec2BdhTHgQ6BmwcwlfmcoGTDDGiUazi0LK+GDlu1KkA1BQEFQgPoRMGwb7YrW
	IlZP4rHhlIPANlGP/AivdRKROsc6EiI5ifV427AjcolLb2z431AgS2JieZqwqajYfxv1RShz4R8
	hjhV8XPghEzUybUz33RpFbDDN6jtSYJhCcJ/XJ1ocYy6EloXJ1Q7zhNFl3XNepMR2pP913jdkvN
	poZDvOqQIrXDRKYCOOLOMaB7NR31jHllmi6icQcN1E4b+3hk=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr436621395e9.28.1798657934847;
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Received: from ?IPV6:2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773? ([2a02:810d:7e08:8800:e4c4:7fd4:ae00:4773])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1074220795e9.2.2026.12.30.11.12.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 11:12:14 -0800 (PST)
Message-ID: <440ea5b1-c68f-4361-9ea9-90623da8f703@gmail.com>
Date: Wed, 30 Dec 2026 20:12:12 +0100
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
Subject: Re: [PATCH v2] scsi: target: tcmu: defer ring free on configure
 failure
To: luob87709@gmail.com, "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, target-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224040801.486-1-luob87709@gmail.com>
Content-Language: en-US, de-DE
From: =?UTF-8?B?Qm9kbyBTdHLDtsOfZXI=?= <bostroesser@gmail.com>
In-Reply-To: <20261224040801.486-1-luob87709@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Bin Luo,

thank you for finding this issue.

While your patch AFAICS fixes the bug in tcmu, we still can end up with 
a userspace process holding fd and mapping to an already unregistered 
uio device, blocking further attempts to configure tcmu again.

I'm wondering whether we better should wait in tcmu_open while 
tcmu_configure_device has not succeeded yet and then check in tcmu_open, 
whether configure was successful?
Therefore in tcmu_configure_device we could acquire udev->cmdr_lock 
before calling uio_register_device and release it after having checked 
the result of tcmu_send_dev_add_event, resetting e.g. mb_addr in case of 
error.
In tcmu_open while holding udev->cmdr_lock we can check for successful 
configuration (e.g. mb_addr is set). If the check fails, return -ENODEV 
and thus refuse the open.

Best regards,
Bodo Stroesser


On 24/12/2026 05:08, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
>
> In tcmu_configure_device(), uio_register_device() exposes the UIO device
> before tcmu_send_dev_add_event() waits for userspace to handle
> TCMU_CMD_ADDED_DEVICE. Userspace can open and mmap the UIO device during
> this window, taking a reference on udev->kref via tcmu_vma_mapped().
>
> If tcmu_send_dev_add_event() then fails, the err_netlink path unregisters
> the UIO device and immediately calls vfree(udev->mb_addr) even though an
> active VMA still holds udev->kref. Unregistering UIO does not revoke
> existing VMAs, so a subsequent page fault in tcmu_vma_fault() calls
> vmalloc_to_page() on the freed mb_addr, gets NULL, and crashes in
> get_page(NULL). Skipping tcmu_release() after UIO unregistration also
> leaves udev->inode stale and TCMU_DEV_BIT_OPEN set.
>
> Unregister the UIO device before dropping the configure reference, clear
> udev->inode and TCMU_DEV_BIT_OPEN, and skip vfree(udev->mb_addr) when
> kref_read(&udev->kref) > 1 so active VMAs remain valid until unmapped
> (freed via tcmu_dev_kref_release() or on a subsequent configure). Keep
> freeing udev->data_bitmap (under udev->cmdr_lock) and info->name on
> err_netlink so configfs parameter updates continue to work once configure
> fails. Serialize tcmu_configure_device() with a TCMU_DEV_BIT_CONFIGURED
> flag to prevent concurrent enable writes from racing on udev->mb_addr
> cleanup or double-configuring the device, and return -EBUSY while an old
> VMA still holds a reference.
>
> Fixes: 7c9e7a6fe11c ("target: Add a user-passthrough backstore")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
> Changes in v2:
> - Only defer vfree(udev->mb_addr) when kref_read(&udev->kref) > 1; still
>    free udev->data_bitmap and info->name on err_netlink so configfs
>    parameter updates (max_data_area_mb, data_pages_per_blk,
>    cmd_ring_size_mb) remain allowed after a failed configure.
> - Serialize tcmu_configure_device() with TCMU_DEV_BIT_CONFIGURED
>    (test_and_set_bit_lock / clear_bit_unlock) so concurrent enable writes
>    cannot race on kref checks or vfree(udev->mb_addr).
> - Update Fixes tag to 7c9e7a6fe11c ("target: Add a user-passthrough backstore").
> - Fix Signed-off-by capitalization to Bin Luo.
>
>   drivers/target/target_core_user.c | 44 +++++++++++++++++++++++++++++--
>   1 file changed, 42 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/target/target_core_user.c b/drivers/target/target_core_user.c
> index 481b16f..4c5af81 100644
> --- a/drivers/target/target_core_user.c
> +++ b/drivers/target/target_core_user.c
> @@ -123,6 +123,7 @@ struct tcmu_dev {
>   #define TCMU_DEV_BIT_BLOCKED 2
>   #define TCMU_DEV_BIT_TMR_NOTIFY 3
>   #define TCMU_DEV_BIT_PLUGGED 4
> +#define TCMU_DEV_BIT_CONFIGURED 5
>   	unsigned long flags;
>   
>   	struct uio_info uio_info;
> @@ -2214,9 +2215,30 @@ static int tcmu_configure_device(struct se_device *dev)
>   	size_t data_size;
>   	int ret = 0;
>   
> +	if (test_and_set_bit_lock(TCMU_DEV_BIT_CONFIGURED, &udev->flags))
> +		return -EBUSY;
> +
> +	/*
> +	 * If a previous configure attempt failed while userspace still held a
> +	 * mapping, defer re-enabling until all VMAs have been released.
> +	 */
> +	if (kref_read(&udev->kref) > 1) {
> +		ret = -EBUSY;
> +		goto err_configured;
> +	}
> +
> +	/*
> +	 * Pair with the release semantics of kref_put() in tcmu_vma_close()
> +	 * before freeing the ring buffer kept alive from a prior failed
> +	 * configure.
> +	 */
> +	smp_acquire__after_ctrl_dep();
> +	vfree(udev->mb_addr);
> +	udev->mb_addr = NULL;
> +
>   	ret = tcmu_update_uio_info(udev);
>   	if (ret)
> -		return ret;
> +		goto err_configured;
>   
>   	info = &udev->uio_info;
>   
> @@ -2306,17 +2328,34 @@ static int tcmu_configure_device(struct se_device *dev)
>   	return 0;
>   
>   err_netlink:
> -	kref_put(&udev->kref, tcmu_dev_kref_release);
>   	uio_unregister_device(&udev->uio_info);
> +	mutex_lock(&udev->cmdr_lock);
> +	udev->inode = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
> +	clear_bit(TCMU_DEV_BIT_OPEN, &udev->flags);
> +	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	/*
> +	 * Userspace may still hold an mmap VMA referencing udev->mb_addr.
> +	 * Keep the ring buffer alive until the last VMA closes (freed via
> +	 * tcmu_dev_kref_release() or on a subsequent configure), while still
> +	 * freeing data_bitmap and info->name so configfs updates keep working.
> +	 */
> +	if (kref_read(&udev->kref) > 1)
> +		goto err_vzalloc;
> +	smp_acquire__after_ctrl_dep();
>   err_register:
>   	vfree(udev->mb_addr);
>   	udev->mb_addr = NULL;
>   err_vzalloc:
> +	mutex_lock(&udev->cmdr_lock);
>   	bitmap_free(udev->data_bitmap);
>   	udev->data_bitmap = NULL;
> +	mutex_unlock(&udev->cmdr_lock);
>   err_bitmap_alloc:
>   	kfree(info->name);
>   	info->name = NULL;
> +err_configured:
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   
>   	return ret;
>   }
> @@ -2346,6 +2385,7 @@ static void tcmu_destroy_device(struct se_device *dev)
>   
>   	/* release ref from configure */
>   	kref_put(&udev->kref, tcmu_dev_kref_release);
> +	clear_bit_unlock(TCMU_DEV_BIT_CONFIGURED, &udev->flags);
>   }
>   
>   static void tcmu_unblock_dev(struct tcmu_dev *udev)
