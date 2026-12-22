Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938694;
	b=eFxXDtMCdEYot7/uXe+LDR2LQv/t8+WD7+piMufyS7iadkm4wQF9GztJVa2YVpVaRUKB
	 ngRnYhSxPxB2ehwxaMdtnjk5mQtJeGUVOPZQJL5oNBUe+XcW4KT9kbiff7uD9emkutgge
	 hMAaJkWdcriIloU2OlU9MGw3ouMF6c4E4sRpA0gMQKVpenu6QlW/8wtJlilkGO0fY5E5x
	 ufUWYk53rwj7/hLzbwizl+P97M44s+2TdXQsbdVv/k7ay55jWQu3E+gUladCjQC/T2t1y
	 0PT7CKI9Pd/AKIPASK7DXENQ6TlIeqxK0C3WNuzilXjVGjr35GSqc0zxjcaWODhYAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938694;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yn1bZa4p7Y/Ap73GIW8hXnNKE7aMLZtJAtRb7RSxaZs=;
	b=27ih2KoMJLWfqgVkBYZP8Eu1WI2W52Ujr4rI5XtfiuKCpYTwriszHKZU6iARPHpdoHsL
	 /qinUtEFoIBy+aY7YmhxrOnmQbL8Hy3ajUZmGgIbZDmITR2b3gnYTFlAIhYxkwPhCQtep
	 nTxnp9x4rTirToPpO4MbJs5J/veSQIYxcy6b2CendBgkbFJa7viUA6I3aN27QwGfWqCCR
	 Ozl+eyjCDiklU+gEY641G1iMCZSh7x1GM6rF6N4OCenoW6u1ort6saEkcRt+CDjBf2Qt7
	 XQtZrauYDPfnsipxgYTpQFh6cZk7v/N7uh9ng1I3FFhkiB4/WuSLxJUezAFw2jG7AlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Dos2/qV+";
	arc=none smtp.remote-ip=91.218.175.165
Received: from mta0.migadu.com (out-165.mta0.migadu.com [91.218.175.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E24606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dos2/qV+
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PWN/X2XIdk/jz15wU3mcCst4lH7W11eB9MxdQh33UY8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797938690; v=1; x=1798543490;
 b=Dos2/qV+YL7TIfbEfpibCel1AjFSlV2Dlsu2YEtRnCspx/JTsSG3vvSUhZVMVlO/ZeOPUY/8
 9iPBnSbFAKIP5ReMCHG4FUpKsy2QpfWnXkOTgiGg9ytZ0jfLaN9cGrGVvTbjniWYSbD1q7hfGHU
 prACCEpsYXyMMY6NO23w/unA=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 8b7a4c4198ee87aa;
	Tue, 22 Dec 2026 11:24:50 +0000
X-Mizu-Trace-ID: 8b7a4c4198ee87aa
X-Migadu-Flow: FLOW_OUT
Message-ID: <ff052e03-ef89-48d1-8f24-3bf62618c5ae@linux.dev>
Date: Tue, 22 Dec 2026 11:24:48 +0000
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
Subject: Re: [PATCH v3] scsi: libsas: Bound the host name copy in manufacturer
 information
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Jason Yan <yanaijie@huawei.com>, linux-scsi@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bin Yu <byu@xidian.edu.cn>, Shuo Qin <23159100078@stu.xidian.edu.cn>
References: <20261222023136.22692-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261222023136.22692-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 02:31, Xincheng Wang wrote:
> The SMP REPORT MANUFACTURER INFORMATION response copies eight bytes
> from the SCSI host template name. If the name is shorter than the
> vendor ID field, memcpy() can read past the end of the string, as
> reported by KASAN.
> 
> Use memcpy_and_pad() with ASCII space (' ') padding so only the
> available bytes of shost->hostt->name are read and any remaining bytes
> in the left-aligned ASCII VENDOR IDENTIFICATION field are space-padded
> per the SAS/SPL specification.

It would be nice to add a reference for this in the spec.

The change looks ok, apart from that.

Thanks

> 
> Found while testing with syzkaller in QEMU. Compile-tested on x86-64
> with W=1 (no physical hardware).
> 
> Fixes: b98e66fa0b68 ("[SCSI] libsas: add host SMP processing")
> Cc: stable@vger.kernel.org
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Xincheng Wang <26031212453@stu.xidian.edu.cn>
> ---
> Changes in v3:
> - Space-pad unused bytes in the VENDOR IDENTIFICATION field with ' '
>    using memcpy_and_pad() per the SAS/SPL specification, as pointed out
>    by Martin K. Petersen. Dropped John Garry's Reviewed-by tag due to
>    the change.
> 
> Changes in v2:
> - Use memcpy() with min(strlen(...), SAS_EXPANDER_VENDOR_ID_LEN)
>    instead of memcpy_and_pad(..., 0), as suggested by John Garry.
> 
> v2: https://lore.kernel.org/linux-scsi/179764674802.5948.15185438668387031531@stu.xidian.edu.cn/
> v1: https://lore.kernel.org/linux-scsi/179758374445.5948.6748716032853142323@stu.xidian.edu.cn/
> 
>   drivers/scsi/libsas/sas_host_smp.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/scsi/libsas/sas_host_smp.c b/drivers/scsi/libsas/sas_host_smp.c
> index 2ecb85356..e71c5b633 100644
> --- a/drivers/scsi/libsas/sas_host_smp.c
> +++ b/drivers/scsi/libsas/sas_host_smp.c
> @@ -267,8 +267,9 @@ void sas_smp_host_handler(struct bsg_job *job, struct Scsi_Host *shost)
>   
>   	case SMP_REPORT_MANUF_INFO:
>   		resp_data[2] = SMP_RESP_FUNC_ACC;
> -		memcpy(resp_data + 12, shost->hostt->name,
> -		       SAS_EXPANDER_VENDOR_ID_LEN);
> +		memcpy_and_pad(resp_data + 12, SAS_EXPANDER_VENDOR_ID_LEN,
> +			       shost->hostt->name, strlen(shost->hostt->name),
> +			       ' ');
>   		memcpy(resp_data + 20, "libsas virt phy",
>   		       SAS_EXPANDER_PRODUCT_ID_LEN);
>   		reslen = 64;

