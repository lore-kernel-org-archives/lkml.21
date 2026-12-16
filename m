Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385634;
	b=WVnrCRcEhuVtaNPAm7ciC6bIJImKRDaJxT7yAwm+PDlrR++PKl6twUqTT9RI+ytUbvoy
	 b5P+MxdEwJHEqUKxkW0DTik45bMQItEsCt7M7Uv1a8lcusTdQQe5RRQ0QzIcBsZQN2UNe
	 H/dKmhxR3lNTFv1kavLUsSo6/uMPsexwSDCVDzp8zl2fK6M58INOMXXfcSxmlMJV9m4BW
	 aXOWZJOVBA/q9fSAwmEEoCe1v997A6vClOOjfCfebwviE3cTbXmSt+4Zxm/Otjlfdxzp9
	 /uzjJTFePGTFjpt7NC1q2L+t3/Kc4rN6JVGJVP0DoFoV7LA7EqgdTaoRSc66DPEfzXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
	b=rOZhJ7cw11J0reat8QQpttN0bX5u6ARTwOPX4pXvQzwggD9DJmqDWRBWgrCA2wTgbXKR
	 +q3RhXEQx+12DuJycZyoMlT7WkDFRgnqqoR5SIPXJZOhSFkH23ESpimw7oFxEzbuYsnTc
	 BTIxq+nxzjZcxhOPT+5ytetF5ZSQwzsZKJqK6THmhxGo8tVk4VthJartWAJ7UmgsJyvIl
	 mMHf3cukLeMBrK60HgaZriwAIDQu4FTGLxFeiTrpqsG5wDnmEjTUjm5gYHrd8j8ldVZFC
	 EYs+9ElL5bSQrdjJeOlCSrC/s3N/4uoycO+ejGRNKZETmvoXV2JqA4vu07lVIrugs3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9498606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9498606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPokM5U6
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1430eec0070so69234c88.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797385633; x=1797990433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=TPokM5U6znyUsZF8XYR9s3t6uzF4IdcZN+XI+XWdc7Z2kNnZbB0YOikun4pSshpFAe
         gi3kdJ9X0juQ7jCXA36g8VSMsOk/K3f8UD2ULtxaDZGKvaO326tTB2mwgw5a01RtE/My
         /FnSLLbShck1ojM9YIU0vHl+0lEMNfO4UhF6/W34C30ctHGOziHhKqA8fC932EsDpY9k
         0CPcYR7qChfboVGVrjPyMNm0HcZjvTOBRjU8IJ/Ip3pDUfhW+np/wxZAbHcSrzc+IByW
         wsuAOq1Vm+NKxpD5SBLrw2P9kpqLYbTvEjUMHmXXG5BJuMMMm/2NBqbQELWE8TRlbiyd
         7RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385633; x=1797990433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2ALotoRyetl5BzvPqRV7R8ykooFzr8CLMHpD25K0mE=;
        b=PKjMMmLvO4oL6bUnrvwCU6IBSchondAnoOiUy0UP9BTzGGFmAqxcQB0TVrtFmJnSft
         NUybuhqfCyh9YfS7x5xNuDALVoK8ayxFa4LjPPfwiWBA/bFIZIedW2bqWBves0AKTV7c
         TBtZJtnXUGTTi9tYnmDyWLQ8/0XpVaM2XRUFQx33DMMQCCswRQrQLtdEjXlUrfxBrkHt
         8nizN+GtEgkZ6xzqTsx2Iy4XLth/AHi6UK/55VqyXMqC5/itjlJ0FwvDLhpVzixS0tEO
         0HI2iHpUpQq3ldvoKp+aX56fH0t85tcxKkZYPGOLNBOsI44kr/DELbWHSigPAK6bB1Z0
         UVTw==
X-Forwarded-Encrypted: i=1; AL+hErFMAdAWUrDYXrtmnNNE+OXNmPBnk66+5Hh9yrimlEVEWWfd1N2vZv0tMn0Gsi7i9LmyBTZkh8vBVe4GYys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhM6gXlkVVvH9DGn1Hp2WQs0N2dHf0bOkqw+66m2UcX76lpkwN
	ugc4TPs5ztos4odi4NhSxGlqo7FyQROf9oC+OQ3rd5LaaQlVwyf+M1fq
X-Gm-Gg: AZFdTZdWp1kReJbH23FF5QiWbBbcn4eGERmjdU7SfVA3AspBkDLRvyHn7yScY41KfcC
	tMnapx/RAZ6gT7e/lFfeXRkemxbTFQPYd33MIW7K0jecUSnlvsAWbWmoEbKuuYHyQ3VxSbFSKE8
	FS+0j3w5CohrYxD0haKzime8bn8LiEYxYdN4vTWiAJ5ScEi/U9y5tYiWJ9lxj7APvqrvFJ3T0R6
	ZPvhKUhBBT+uLbE8OtjSTWhFwmfxT3QuHO4FGErlmTlq69nBckWNgTXhjfHirkkJ3W9xAaixwxg
	91zENi3Q5jWnbyG+xsMa3riRuJEAFrvhB5Hye+NA1jyICJarNj7DIkAvJ5s90/UO50h92V8Z4TY
	TcF0fe0zGqN4TvS167Wfo1acjjNdpolDuFrRXmjcAlx+WDPqK6x26opIrOM5XsZ8YzLAqCAGxP3
	SVMyCRnB/NSKTxYtJegWbAfz6Nfa1J/ZOOT+OuoPDs6oTDK/ANj+O0mGH3PgUNbh3GDlTzKSs0s
	vm3wt8lkU4Twt7guLafaa2pNSb5hlk4TEyWRfZv/RWcvmBK8BJMxtSGFnf4Kd76lxpZ9DqS15cq
	/dozl6PCRbTJHdDPKYqrOABbgzPZ3hJEqAwK1m6gLZjPxIqrf3UlkZb2rgVIVodKXoIdr7CR2b0
	DGnKLwM7uB3VNUk9akzSPajDd
X-Received: by 2002:a05:7023:e58:10b0:1b7:7c8a:233b with SMTP id a92af1059eb24-1b855475878mr1990956c88.1.1797385632938;
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm7452146c88.6.2026.12.15.17.47.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:47:12 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	Connor Abbott <cwabbott0@gmail.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH 7/7] drm/msm/gem: Add VMA map_fence
Date: Wed, 16 Dec 2026 10:47:05 +0900
Message-ID: <20261216014705.759-1-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
References: <20261215223743.233144-8-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 2:37 PM Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Use the existing job fence to detect if an unmap on a different queue
> races ahead of a map job.  This way, any failed unmap is legitimately
> a kernel bug.

[...]

> @@ -1471,6 +1517,16 @@ vm_bind_job_attach_fences(struct msm_vm_bind_job *job)
>  		dma_resv_add_fence(obj->resv, job->fence,
>  				   DMA_RESV_USAGE_KERNEL);
>  	}
> +
> +	list_for_each_entry (vma, &job->vma_list, vm_bind_link) {
> +		/*
> +		 * A VMA created by a remap step splitting an existing VMA
> +		 * will already hold a fence from the original VMA
> +		 */
> +		if (vma->map_fence)
> +			continue;
> +		vma->map_fence = dma_fence_get(job->fence);
> +	}
>  }

The original VMA only holds a fence until the job that created it is
freed, as msm_vma_job_free() clears map_fence then. After that, the
prev/next VMAs of a remap start with a NULL map_fence and get the
remap job's fence here, although that job does not map them: their
pages were mapped by the earlier job.

For example, with V mapped by a job that has since been freed: J1 on
queue 1 unmaps the middle of V and waits for an in-fence, then J2 on
queue 2 unmaps the prev VMA that J1 left. The two do not overlap, but
J2's unmap op takes J1's fence as its map_fence, so if J2 runs first,
it fails with "out of order unmap!" and the VM is marked unusable. The
same happens when a map on one queue replaces part of V, and the rest
of V is unmapped on another queue.

Maybe prev/next could take over the original VMA's map_fence as it is,
NULL or not, and only get the job's fence when the original VMA was
created by the same job?

This is from reading the code; I haven't reproduced it.

Thanks,
Jiwoo Kim
