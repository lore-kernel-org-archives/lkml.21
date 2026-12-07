Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650534;
	b=mgpOKnwdybf10k7ghbY7imYEDZetRzbQypnnAxfAXiVnN/QzDwumLS3OWtjoNCat+qc+
	 ryTlnkmJMhzkRrFN3OHZSNtkJ8yun/WGNEpXqaY8IH1PBbCLqQL1hUA4tOHcTS+aWGL31
	 Qn8enARRep7TuhU7Ykonrz00P3aUtn/MQCRSlN0grYDHpD9RzGWX0ovIcnGnYI3CBxsyw
	 vFuCpHYQtLe6QirnDxPpOiyh4r3F2AAoV7Grgbdj9ttBHa+Cm0trLi20F32KuhSAZ6eBA
	 9dVMZyLDbyU1hPF/WrbbV7AxIrxVXyZ1MGhx6TrHbkcP8Zole9Lay3PGC4P2zuzSJfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650534;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3HFpIS6EfsTMYrJ+ukUrxQs5SOE/ISxBKFfWDTu0ReY=;
	b=jRWQS/SPlz6iRoQSJebEXZbnDF7okFMdbEXQOoKcn5+yKHe58+kEu1jjUpBYwiPGHgqw
	 OnS3+Fk4/WwfXxh4zIzNRLRIVuYi4aeF0cSicNmGOTxRDN4rNAfBLgtpGNSuyqSqeaeNt
	 vYo6SXsbdTjFtnE2q+UWc2MnkO95IqT+ws7zXbcU4Ti4sBxMZljVd2a+nkQKQCfEMQeU+
	 ikJF+Arm4VGIEMU5EGaLGjNT/LDKuyPsjyYS14n25tgM01zNVV3RvC1W4FNVyunHZZt5j
	 /fQ0bPNVH6OEfk8GIZMcYiknpbTTbKVS5LOKmcJP6K+ZF0Frw7fdrxS9efiVY8hXWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdQx6ZJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D20606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdQx6ZJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562111F00A07;
	Mon,  7 Dec 2026 13:35:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650533;
	bh=3HFpIS6EfsTMYrJ+ukUrxQs5SOE/ISxBKFfWDTu0ReY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TdQx6ZJzbvob2bHkPFqn7gRNq05e00y7QNzOHFI3TAjtviil6syyZYKYdTYEwoZwo
	 FQAa2txXdwgo31uErfEut3L4SIIS2KvC1XD3r7RAza6ByFlHnHmEoSAusef68QaQiM
	 MlowkdcYYQbNV+2QEfl2owOM2KQYjt172qLAueEi0uxrEZnL0C4wBV3gvJGiRRIWMJ
	 rr+tkUpT8ZJ/EhdPw81QC0hWr4/5O+PYQBIxDNQiz1QQ72f1d6qFe52J6PvuxCs4Lf
	 t2jSOZj6dr2GwOPk/RR3C00ykZ3eCn2RUQyN9ju4VkS22cOlKO4QKgYa3GCV/H17Rg
	 aa//BTFJ0mBBg==
Message-ID: <83e721e6-00fb-4dc5-b131-f4835b72ea38@kernel.org>
Date: Mon, 7 Dec 2026 07:35:32 -0600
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
Subject: Re: [PATCH] firmware: stratix10-svc: Keep the firmware node
 referenced during init
Content-Language: en-US
To: Zhu Jun <zhujun2@cmss.chinamobile.com>
Cc: linux-kernel@vger.kernel.org
References: <20261112071702.154496-1-zhujun2@cmss.chinamobile.com>
From: Dinh Nguyen <dinguyen@kernel.org>
In-Reply-To: <20261112071702.154496-1-zhujun2@cmss.chinamobile.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/26 01:17, Zhu Jun wrote:
> of_find_matching_node() releases its starting-node reference while
> walking the tree. stratix10_svc_init() passes fw_np as that starting
> node and later reuses it for of_platform_populate() without retaining
> a reference of its own.
> 
> Give the iterator a separate reference and keep the firmware lookup
> reference until initialization finishes. Use scoped cleanup to also
> release it on the no-match and population-error paths.
> 
> Fixes: 7ca5ce896524 ("firmware: add Intel Stratix10 service layer driver")
> Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
> ---
>   drivers/firmware/stratix10-svc.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
> index ef9d39c9ff01..0df1786b2e51 100644
> --- a/drivers/firmware/stratix10-svc.c
> +++ b/drivers/firmware/stratix10-svc.c
> @@ -2589,15 +2589,15 @@ static struct platform_driver stratix10_svc_driver = {
>   

Applied!

Thanks,
Dinh
