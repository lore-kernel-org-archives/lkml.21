Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594395;
	b=WppkWyS6AZ2mXbZJby9FDw09IMNpXQ2tcaUIjkSpyesfL1IOUveL+e9G+S601KqerMUo
	 yxjAD9cfyRdwmf82qVe6mhDxknwloCy6jU+XZ31eiuC0WNJmtGhETMixzL0GWBVXLYGEQ
	 byw/wTOPzsRHdzz/6vsH6eAzpMONKPCLEDK7VgGQrdzl408NHYQdU4USjr53rUF0Z3OCh
	 pJE+xIVGOe/JrjysOPIUn/426/PAiB8vvuITHURGEf9qE24AWOS8YG1blAkOiv/Z3l7cT
	 faWw4ma1Ld/omKnf5taKBtoFRsjz6/ncEg16MxS7D16FYRWdTL7xgLcBapRzW4cxXiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
	b=3ESu0UGCmmGVPQk3dZDgl8QMIwrCKKy9ocoOSfqm2eYy6Bu6JfxpqrX7Ut926byjpxCq
	 0z/2JRCI6RWZ+JSrsDUI9PEsfKkQCAswWVYnN6UmRfCxMnKavJrQunMCskRk/+se5Nlyv
	 CfoIl21cA89IAT4LlY6wJ0nCjZuk4Lpv9Unk+GvkIgR/qnm451Pcq32JqpyciSJfjhM6v
	 OGkJH4HojjkVF5b0KIAg5mR0WFCDA8MWY2p2Wrk6QpTPBZ3+XlOMKnD0jUY3nJexJBJU8
	 UIOOXIk3rrGUKfyKzJQ9mpWYuGIglT+FszBG2deU1zvqlaLyLIj4mrbKMB+mgDbJoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r;
	arc=none smtp.remote-ip=74.125.224.130
Received: from mail-yx2-f2.google.com (mail-yx2-f2.google.com [74.125.224.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48112606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48112606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sjwe8X2r
Received: by mail-yx2-f2.google.com with SMTP id 00721157ae682-8b72a042330so5303877b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594394; x=1798199194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=Sjwe8X2r/ARQEV6aCE9I92BW3xFInjEic3uE60PD17nPOTHpdzEY/Lk2PKTuYCUlyy
         rup19yweMhhhoen89TpRk7s4SBlE0Al59NFyAfNekIDGA9LNNsYIR553fJADnkg7IRe0
         +o5E/oBjNDbpS4UKwFBRO8Vh54LRD3OoYg0yb+rij17Ty5bjQG8X6miz0eSs1lN0VFEJ
         axGulsz0/l78jDiyDVHvsbfImCKN8mwFBHXoqLfFts4BcWIF6H7vzsvVEQa22ydwUsxS
         2cvdFErH7J2kz4t3PVvKA1AOvxCXXpIq3pyFjZUQ3I/H08GNCbdi7XDM758FAWOJNIiy
         ddbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594394; x=1798199194;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGEUSfD+2srUIpMCrL2lKhd+370hHRVNBvE51ZQeozo=;
        b=GGTbpRaBy2lhRXYPrG2i0kJhRt+Fs1G8pHlIZzSD/xBid4TsEKmgQcBSWVP/7f4v+A
         qTByme7rOQcH25FR7et/GHDR2qQqAKj+BUCIkvNz7X2ZjYGzABotMs1yDE22h+jwwQD7
         50W8l4TxBU902EZNHUfTW6gvko3hFwNX8c80I58tzFIF/oVf5vkF/CAFIcQ55PG/lGFN
         LbMsvcE/EgoXSnQzlTL1Gdz6zXqgdY0GK9x8t1wTMaM0jvTFDePOdsFB09DdxpNyA1o/
         Y6uEvaRFIG2d1nC0PhcsikpAVjyHnij0hnoxMD4AXncryTOO0C44ZAkPixd64PZilEgV
         c+pA==
X-Forwarded-Encrypted: i=1; AL+hErHy96OjFZQ0/yrsD+VebZUD9O3/hbZvlxEK+NDBkQONu2soMRd6Vw0lv4idCql6OkCDQQrlJpNq/auPtok=@vger.kernel.org
X-Gm-Message-State: AB4q+uExBZGYyrkLH7Trcby3SvxU13mmnfUIML3koQ0iPCTWckiGoxPk
	0ihRt5GZsUdlLnH09ZD+APrlsIkA/5JfiouW3d7fcdUsOsjhAXGVn3KB
X-Gm-Gg: AZFdTZemtjhh37IrY1OO7fU8eU8e3BaglQkTG5Pw1fOSZYS/dnRXA49ThgBUvIO8Oik
	GJXa0+fQAEmg1/a3sXgMBYScKCuupbnFHEwbRz3hex0ejqbdiDwfZv4HHkC+taoDcARhfsWWqvd
	iEDN4/Rw3b+FqAWVyfgv9iig012n7CU+w2bKcQUxT90JCXHNRLSu9LJjn6X7JxbZ+x3/Vuhyesp
	xuwQ7m0/lQcameArLgoBNlxnWA64d517T6NQuKMcvOFR2eAMefY3ccqGuylNhgkKqsMYbeJzm4d
	v6RLVwgLfVRULCZMm/MUHX1FkQPVIgoDo264a+N5fgm7URYEP9N1tNBMRAbmP/UlzGC4C3THSMh
	h9EIRO9ftAGTL9rZhxO7+t2fB8yfuDZIuzkxZYaOOXeRTnp68bFD2XWDjbUipZ0o/gMHog4FGM4
	qcP+IIZKIzdE2adInL7otz7obWvptCZfqFa2MYpkx0wbmO37vOmVjJ8ycvD4Gs18zXBMbd5Rdgn
	e7DFn7idvqISrthuG0PbWoxRZM9eiV7klyhs4+Cl0pMq/nyr7b4zwLoCvJOsUUVceUZO9h6rsNV
	h0EU6D0d4cmfHrGKuqB6OpNlVM3mMQPJdNQbTeTk8eNiQOcZxVD+3ETa
X-Received: by 2002:a05:690c:6893:b0:8b7:cc38:d3c9 with SMTP id 00721157ae682-8b7d8a3e031mr21053677b3.66.1797594394305;
        Fri, 18 Dec 2026 03:46:34 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8462cf4sm53180827b3.26.2026.12.18.03.46.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:33 -0800 (PST)
Message-ID: <e3a7e0f0-f5b6-4783-b055-5be4a05d37bb@gmail.com>
Date: Fri, 18 Dec 2026 06:46:32 -0500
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
Subject: Re: [PATCH v10 05/11] nvme-auth: wait for authentication to finish
 when changing keys
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-5-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> When changing DH-HMAC-CHAP keys in sysfs we need to wait for authentication
> to complete on all queues. Otherwise the user might change the keys while
> authentication is in progress, causing the authentication to fail and
> I/O to be interrupted.
> 
> Fixes: f50fff73d620 ("nvme: implement In-Band authentication")
> Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/host/sysfs.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
> index 35f871e3e0c0ae49b390f0fb64c538796207a98f..13f3229b36a5319f5cd66cbe662a3234df06f9a4 100644
> --- a/drivers/nvme/host/sysfs.c
> +++ b/drivers/nvme/host/sysfs.c
> @@ -843,7 +843,6 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_secret)) {
>  		struct nvme_dhchap_key *key, *host_key;
>  		int ret;
> @@ -854,17 +853,21 @@ static ssize_t dhchap_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_secret = dhchap_secret;
>  		host_key = ctrl->host_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->host_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(host_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> @@ -900,7 +903,6 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  	if (!dhchap_secret)
>  		return -ENOMEM;
>  	memcpy(dhchap_secret, buf, count);
> -	nvme_auth_stop(ctrl);
>  	if (strcmp(dhchap_secret, opts->dhchap_ctrl_secret)) {
>  		struct nvme_dhchap_key *key, *ctrl_key;
>  		int ret;
> @@ -911,17 +913,21 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
>  			return ret;
>  		}
>  		kfree_sensitive(opts->dhchap_ctrl_secret);
> +		nvme_auth_stop(ctrl);
>  		opts->dhchap_ctrl_secret = dhchap_secret;
>  		ctrl_key = ctrl->ctrl_key;
>  		mutex_lock(&ctrl->dhchap_auth_mutex);
>  		ctrl->ctrl_key = key;
>  		mutex_unlock(&ctrl->dhchap_auth_mutex);
>  		nvme_auth_free_key(ctrl_key);
> -	} else
> +	} else {
>  		kfree_sensitive(dhchap_secret);
> +		nvme_auth_stop(ctrl);
> +	}
>  	/* Start re-authentication */
>  	dev_info(ctrl->device, "re-authenticating controller\n");
>  	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
> +	flush_work(&ctrl->dhchap_auth_work);
>  
>  	return count;
>  }
> 

