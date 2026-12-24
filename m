Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798119291;
	b=hPgogSxlTM0IRTEA8R07QQlFPmkoLfLUUxWyNiv3eWLY88vUKUzpOpvbYQZNvLS5irw+
	 9EJeSWGukWpE6fLandjiEXnUs9VLxEpKrDv0qPsGoLvrpkaJtAS87YSWWCgvaRYHE/FFt
	 tLVP7fonW8ODfraXUXHosbKzxnSzB0yrSqfL5F+nqQPKH7zYRtdf07VyDEwX/KLH3Mfj9
	 cs3HPDYmmHkpLyzFDCbO2W9J79mwEPg7UNzG1S/tm0ohejc/hEwGemOR9k/Uhts1bpgJM
	 LA/pVAsscf1cv9ce8fKhQePAXcnm+6M02r0ebuS4vNzZTXCqMSVtAnGOL4VI35y7BLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
	b=Qn2jrYNJD+7PSwvtW358e7AbWS/Dtt+TZx8i+UVv+ajB6K/99r/gVMduYh98eqJ7gYgy
	 a/O6O8wwz7pOitiRuioK4eqapKkj7hGeOE3QZ0G7UtGT1O0GJcciBXBO/2zJvJdFBknO5
	 5xuonJKmQTj+iKrg/4xc4Zgif1P5ue42/LXpN31jW5biRFzfSj/XZbp/eXVVkjoiWudJY
	 mZiNWzArO4wvwTeDl8eddOJaNueIBrMkd394EJNQFVrZjgjB0qDkUMBn/GCwirs0pFeyu
	 qoRjzE0esQX/qB0uC2omY8ebv4XsH7YZhUkr4aPQ6Y7ua9S3el3ypRP566CJsgTaMJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Zs+0Dqt;
	arc=fail smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFA6606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFA6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Zs+0Dqt
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso29121361fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:34:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798119289; cv=none;
        d=google.com; s=arc-20260327;
        b=IVuiXLXb4d4BbsSgl/MZkhEhL6YXHz2d1sIDDkp3iJk+PVSBevnFMN+rnavHf2mWUN
         Oy8fLSGjyrkDwCLp/988BN6SUibg2CPMUrpFuC2F2V5smxYuvSXnWfG6p/9n6ymaKnoU
         q/6fyyW4HNrOHVoBaBq2GESYvF9/DPFxVzMrmdG0USO+g/Bpuud3X/J1nnXHZt0Obm7Q
         KW1RRnILIUx6rJzUG49Qnwpgp1mmKJEOAThDcs426ykTNKHJMxAYPXyRQNzmjcWn4wp7
         8UbjCmXTrGnU4LFCWx1DdndTdAs3M2641RrjyBWsuRkRAsnqF7SNXgAeifjtlnX49qKW
         xyxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        fh=mWbEPoQjjGjZKfwnp5z7Bsu/C39qa73xZm6q+r8Io84=;
        b=Ei7C4CdZMWJiNLhmR0w+/lM6mo2LascY0rO/tzbOueL+N0bK1x5IAWqq3S/fpVYteU
         gxL7XNuPv8zJzfTpfW5zhdWtHBsMA92UvXAMjs6zX1CE5BaKF/EBdPq4En+k5TF3jS8f
         a78/Ktsa8PYOQafUDq8bLsMbG0Pqt9qs34EveVWlz+g+mwjz1gvpQaCQC88trI9OuYuy
         73e+rKJwu7iXppkvshDl1eR1N9j5FulT5BEoQmnGy8gKPdCAEmqaRbvbjXOj35eDdsIn
         AUvclb6RPvaflS/LEu0R9JRFKf0fXjHS2EtlUXTDdEL2AfZiK2QwOz8QiKfS504pJoI4
         TRAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798119289; x=1798724089; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        b=0Zs+0DqtGJRzDV+rvr7ZIGIp39a/Xe9zaIhYyXunEyqfE6TtWbYtqWAlEZAc7qvxSw
         yPcvzqtkRNTbCEhCP/8Wgc1YD19+KklYFyWQT/DBnRBZbDtx60WvY/h95P7XGlbbXcd8
         vEgyvPH7WllwyPPaO9FPKo25WGbXkwKISodC/Ux8n0kGcvvwCy2XZlyHplfbww0kKr2m
         YrRg+f1DtlIDOXyhz0hPEDaUGxScEo8rdv/bfMfcFAZauMRJD615xap4ROjAKQkeP0PO
         AqSNutJSE1Dbxbl2k3LB4O7NOFAde8vawoYCjVBDMTQVbbDljTPHttN+pJn6Ccz43wyj
         D6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798119289; x=1798724089;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LOT/0J4BSOoGeX/L6AFZ2dAQ95MH6l9h/bFIxyl+I3I=;
        b=0G3xOA7fUYEa2F56FJO/WWtPB5hNorfSCm2xe5AQeCXnv0O2twM1iez5CB+TZ6c3G2
         Got+s1s4OROS0mNVBIR1VAPg9bKAxz38AS35Fz77gkpU+gREHB/seXDNMsvhVwmHFSmZ
         H7WZYY+uHQAz216n9MgbTEKUSMqrcdPlptypFhHt23QKNgr7gm8CPc5c61C27JvVioMc
         RaxqWEhzs4VDRKiCCEIIPlbc0hF2j5USqKlTb9FBLTFSTDA15JLreT6KUCgCRnu3nwo4
         0ySv6JkIn0v0t+NB7yQ3Nj8K1tp8bjv2CxawDLIHhmPLv/Qu9wC8hZD5S1RpoOCPrOGS
         3ZSg==
X-Forwarded-Encrypted: i=1; AL+hErHHBCF9XCI3PbncHmtY/WqD8or26ncFiNnxTQkffggCjmi08O+vlIfxBcQlR3x43zbfo1FVyIXIbMS/Q2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPYscyQ3dWgI/kUqQuSXeTwemqFPIpy5hk/+XkGf09zOkwlBPX
	mXEQ6/U28nbBGQaf719aY9zRq+u02IKGweP1UNUwpqMwosjezVYDDeCPP0CGtmrly/yOqVpmWuY
	kBe+3gcjbicaLNoZaYxpaKcx9nMvAinA=
X-Gm-Gg: AZFdTZfg/YQEHyW1jWFL4D1YdKVOx0xf5hEQG/w9FcE328UmPlmlwiDD2L4TVIKH61K
	3YCR71VOJ/0RF2TW0omlqPTSHdV12VwU21CssPNVXbo65kVoqbm2MrcOaG8msu6YfoZNQyox197
	VH71UQ/Y6mOq5ZZt9VnJefOolSBHv+h1cgXa+Ku0Skz/s+Ei8ao3LpDLmyqqko/CEiXRYfuJQHx
	QGF4IjLMIDdUk36kjEK/KQKIHqx6daodVALkEDPlLwWVAzZjUeYGhqeFdThVksQpZly5womIFNJ
	q65FWm7maJ00nQ99CftCiHQtAjV48qcLLkRgxUrkgXoBLu+Nd+SX6HRlhrGD/sVcBM82LT8CgPE
	h3ap/dKVpfO/gp/PNc/XkMT1RuQ2nGQZBc7JeKZ/Ot6o0fYbaZ4XEMEzxdg==
X-Received: by 2002:a05:651c:a346:b0:3b0:4264:9896 with SMTP id
 38308e7fff4ca-3c253b5986dmr25710531fa.4.1798119289000; Thu, 24 Dec 2026
 05:34:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 05:34:48 -0800
In-Reply-To: <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
References: <20261224-f2fs-flush-devices-v1-0-f3429df74774@samsung.com> <20261224-f2fs-flush-devices-v1-2-f3429df74774@samsung.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jingbo Fan <fanjingbo1@gmail.com>
Date: Thu, 24 Dec 2026 05:34:48 -0800
X-Gm-Features: Aa3M54qBihHmrK8bhAUrqWnVTojDZHLfbWosr77QZeKPIkfxaOCXFauR_y_rjoU
Message-ID: <CAEfkMD8BuJJqoECOXLVuZ4TSWhnoeb2qobMG4Zmc28GabgAcCA@mail.gmail.com>
Subject: Re: [PATCH 2/3] f2fs: flush all devices before a strict fsync of new blocks
To: Daejun Park <daejun7.park@samsung.com>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, Daeho Jeong <daeho43@gmail.com>, 
	pdaejun@gmail.com, linux-f2fs-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daejun,

Thanks for pointing out the multi-device issue in my patch.

On Thu, Dec 24, 2026 at 07:48:36PM +0900, Daejun Park wrote:
> +	if (!atomic || flush_all) {
>  		ret = f2fs_wait_on_node_caches_writeback(sbi, seq_id);

On a single device, a strict fsync() with has_append set gets here
with atomic true and flush_all false. We still skip the wait and the
flush at flush_out. Even with 3/3, fsync() can return before the last
node bio completes.

I'll drop the flush elision from v2. Even on one device,
f2fs_submit_cache_write() can submit a plain node bio that's still
in flight when the last bio's preflush runs. Waiting for both bios
doesn't guarantee the earlier write is durable.

I'd keep the caller's atomic flag unchanged and pass a separate
atomic_node flag to f2fs_fsync_node_caches(). That restores the
node writeback wait and the call to f2fs_issue_flush() here while
keeping your flush_all handling.

I plan to send v2 of my patch on top of your series once it settles.
Let me know if you or the maintainers prefer a different order.

Thanks,
Jingbo
