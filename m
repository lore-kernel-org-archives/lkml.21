Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160056;
	b=fLQ3hjcc7mQwzU3wC7Xa77c//NS0+VKaqsdRTwSvLs0/MfiuC0e/2CBf97AuUc9EBdmM
	 mTFJ3PeYbVpoT7R3abrNpb22kDmAeQgrdoYCX4AocGIP9FG2gCp8RjqJtyTANDow85wAS
	 cmvqoaj5gIsrwuT6gn6IWtXt3jJn3duxRBGFa01mAi+efyUS1tIc6PRgbvj4wGyqsVegg
	 IEJyECCq9ZGcW7Z5XpBJx3HMJprgpIpg7Efy2Lem2INyq+eZTtb5fAIArXsyOwL85cMuq
	 kLF19jSEJdTT12yvcFfU1ddRkbWjH4zgrgn+tnT1eEtMN0YhpWLMyb+fkS6ejvrcZKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
	b=Epc+tSqcO88mim0Ja4RibNSS8P+zaLH5SWTyibdmMt2WObwCEMUmykl5njoAnIIkvUzd
	 IZj4VM/8JUTuKj8ygFNNfmz/pJTCEEvdBL8xQ9xt/KDRlgAnSRwKWGdlceGKUOcZ9Emm9
	 NCVRck93GqtgEUSFRS62RRUzQQLotxCzE7rrGNHAN+2jEpBmoYC3eWxD+9MvTu5Y9xfBY
	 S0O2wlLFSixkBjZHiQlKyP0LASYfiP6lWd9px7FrTivjW+s0TKh7zqZrPfgXGYOg5dnic
	 uLKoyaCbc6s+3co05tX0ntffos0r9VFXW7PFpuuyFhKiHlf9sn5khqAC5IvD0rbQ1Zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8bycEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF34D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF34D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Oc8bycEc
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so655a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:20:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160054; cv=none;
        d=google.com; s=arc-20260327;
        b=Udu18Qd/3GcoumEiOTh/Y68i+YDMUuyMRhVepC1N3EXTf1JxYPJ9oigKO4fQ0nwSlt
         tAH3rpN3ixaFipCwZnx/Ed7jSAC07sDSfoiIdQGxkpQ6yMXVvjyJU3lQzR2/RzHiRdK+
         4SfgZtIEekkZLiATcIBVEyAUxiXT25Gfj8t0Ipetyu4tlBudaX1DNc+bEuzhlOzyXYaJ
         ofNoV/euMKiiIaHJ7smPdQ3XzaRJP7iUOhTNW1xYGKhKcN5CxYseP9HXADlAdxdVaTZc
         7nJxZEMBwqSCZ83kiMACHVdepiKengOpbnJ0BTl6KHaswUg/obnmSGu5wvuBLIFhbkcc
         dW2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        fh=3G+g7JuTVekkXfDxvT9YRIXCUa9kkUUqfa3Td+bMUmA=;
        b=oqx2Z3sqsFijoQg9Wj2hRvEek9hfcLvG9gP+TD7GNO63omEBwCPtYuvIrgcH5z3HFM
         /UZfaLbqUmC942DE8n5pzJWr1wsPnfLB0oNLOxuqtLf+0nDwFB916Tu0eQcyc8jazrjB
         0Ef7swRVWEdMfUgDkzxcVPk0e1YFzmTPwxmqRjc4zd2X2dNax9a7NoyzzoXtZuLzDzzN
         lYc/6PEMwznkqFHROAhNuXB4bHDN4lyJ728qg1pXqxnDEnr5RDHcqG+hGyF0qWucUceu
         6YBOMdDrmzYl/qdYbsZsX9ZPMBFNTw2dF4nQZAD5h+eTYs1MWc8VFLfJvhFlZ8wQV/KL
         Lfxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796160054; x=1796764854; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        b=Oc8bycEcVVOIGPyZfoBfGWVHuCFtp89qqg7N6FA1Z5xt03D9aZRTeanNrXaAsTiNHl
         kNTgZoUX54tPS9cF4OCLU1qMtbpnuLh4i3ITRJOW1cRo8rm1O3puWR1PRZFpfhxpO7Na
         92cHq5U3ASa9Zi2Ue/Z5JUfIpsSQZi2bGdNW4acTdqFxLq9WAoItaBgBuk32BwAdyRr/
         6ZnmxntsB5Rk+BCg9d4atGYFJHfLz4vI5JZvdxTlUxajW4l1eNUrXiVjPDDtxLiF4/k1
         yPDbExCfwxSN8NpGoFRkycEa/DqIbdQzJ0GIZGpkTB2jLRIjP3wHlFXHujAFB5mXFjVS
         3ZBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160054; x=1796764854;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5dvqAcd209rEHq/Ox82SroW5IwCVLNDrqVn4yJcVexY=;
        b=CryT4bpvJdEbNUPiRMaOcP7midk6FbZvUYZfqd5YiL1gHv7dWKRHizkmG2wVzY3DfF
         joEPawz+b6k7YNNYfZWc3aPsFN2YzDkikzbdQmXctHaOfMOUaNEuDnPKIs8tKYyILW9P
         g0FCyr2R+7OvaongyK0wgHCGbdRv2kjtSCy4+2C6LoQYLG9K+v7bUNHRk6hqT+M+itTC
         9YhWPcLV/2QHUdrNN2LuzLJJMFweM8bLMhWrhpIocvVuVIDYf5bXSGvdAXEPXJt0+Eor
         vAOCwCAr3Cub4+oBz9mbqlBIGkrzNJX2fCm/oMCd7bBTXZLh8R2mAZf5HCaNhhH6uFug
         dxzw==
X-Forwarded-Encrypted: i=1; AL+hErEhdiva54EK9FoAFOwQNPvkeeHqb2lndlycFDLgkWQ2A/viMiYRr1jjm99PIkLUHcJIwOuG5kb97b0S2ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z+F3GYe4dq61SK/fFlISGCyY8FE3SS6hMCGhfCniaPAdwgOqxwd
	sl9kbnq2qFtRtG62VBJyWwSXhn1vXNhm67ujqBE7YgXLbZcI/3iDp4szznbX6pMO8FI1F9u36ej
	vjkC1MnXQPtK6d2wPlnna4lc9PAgc5upgv6Wdaek=
X-Gm-Gg: AZFdTZfT6TjlfZYoaBTDCHRvCQayELz5TqUzSjZEky/TjEGO9sXvhNV3WlVfeLtBiGh
	bkl0ZDBGU8fu0ZCiooeZh+sGssAAOKCIw8d7xaHQkrDJ1FKQyj0vqTEuV4XkeNraY03LxeCc01A
	TP+sRsj3i+gTGYcCEWVZBc+oNOg38+XhWwXOJTl5b3sQ3O2nLKO8Ik/rPljlmfSqLE5cvHb5jFR
	kXPubTCClhQlXFhfRMYrJZgrXg8F2b95UHwb5VLjkvWrlEaVn6SXPHZkWTIden/8eba36jgIljM
	lrL0/hiqGJ+3bYVOk+9hO3APfY8iCYyon6vPBHVS1fepxsGjCWlmaCV2C5GMKZwdJdtxOyTlwjN
	zluGz9KRQFex3Fc3lDvTYLcmys5A9MyBGO3lELjJUI4giOd3bC2He66cEunOvd3AU9A==
X-Received: by 2002:a05:6402:501d:b0:6a6:7dff:61ab with SMTP id
 4fb4d7f45d1cf-6ba6edb6a8cmr960803a12.15.1796160053709; Tue, 01 Dec 2026
 13:20:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201052947.2306233-1-gokul02k@gmail.com>
In-Reply-To: <20261201052947.2306233-1-gokul02k@gmail.com>
From: Jacky Li <jackyli@google.com>
Date: Tue, 1 Dec 2026 13:20:41 -0800
X-Gm-Features: Aa3M54pwRoB8yRS3_vfCnVtmKgchgrRgaXJHGvRdcppKY5ngx9amE20RVnL9lgk
Message-ID: <CAJxe5cuYaUJFBOmvC72TSK9Nc10Jh=b2s9TO9sto0VVXrvu+1Q@mail.gmail.com>
Subject: Re: [PATCH v2] crypto: ccp - Do not hand a short INIT_EX file to the firmware
To: Gokul K <gokul02k@gmail.com>, Ashish Kalra <ashish.kalra@amd.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, John Allen <john.allen@amd.com>, 
	Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>, 
	linux-crypto@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>, David Rientjes <rientjes@google.com>, 
	Peter Gonda <pgonda@google.com>, Jacky Li <jackyli@google.com>, Atish Patra <atishp@meta.com>, 
	linux-kernel@vger.kernel.org, Tom Lendacky <tom.lendacky@amd.com>
Content-Type: text/plain; charset="UTF-8"

Hi Gokul,

Thanks for the patch, and for the Cc.

I have no objection to the code change -- treating a short read the same
way as a missing file is reasonable hardening.  My comments below are
only about the changelog and tags (I wrote d8da2da21fdb, so I may well
be biased about what it intended).

On Tue, Dec 01, 2026 at 10:59:47AM +0530, Gokul K wrote:
> sev_read_init_ex_file() reads the INIT_EX non-volatile state from
> init_ex_path into sev_init_ex_buffer. When the read returns anything other
> than NV_LENGTH it logs the fact and then returns 0, so the caller carries
> on and __sev_init_ex_locked() passes the buffer to the PSP as the
> platform's saved state.

Calling this "the platform's saved state" is a bit misleading.  In
__sev_platform_init_locked(), the driver relies on the PSP's integrity
check and the SEV_RET_SECURE_DATA_INVALID retry path to reset invalid NV
state.  On a valid read, sev_init_ex_buffer holds "the platform's saved
state", whereas on a missing/invalid read, it is just zeroed/garbage
data that is meant to trigger the PSP reset and retry.

> For a truncated file that buffer holds a prefix of the old contents
> followed by the zeroes the page was allocated with, which is not a state
> the firmware ever wrote.

An all-zero buffer isn't a state the firmware ever wrote either (per the
SEV spec a fresh NV buffer is 32KB of 0xFF, and that is also what the
PSP resets it to).

> This dates from commit d8da2da21fdb ("crypto: ccp - Initialize PSP when
> reading psp data file failed"), which stopped a failed read from failing
> the init, so that the PSP is still initialized, but left whatever had
> been read in the buffer. Before it, a short read returned -EIO.

That is an accurate description of what the commit changed.  Leaving the
contents in the buffer was deliberate, though.  From its changelog:

  Before the first INIT_EX call, if the content is invalid or missing,
  continue the process by feeding those contents into PSP instead of
  aborting. PSP will then override it with 32KB 0xFF and return
  SEV_RET_SECURE_DATA_INVALID status code. In the second INIT_EX call,
  this 32KB 0xFF content will then be fed and PSP will write the valid
  data to the file.

> This is not what the interface promises. Documentation/virt/kvm/x86/
> amd-memory-encryption.rst says of init_ex_path:
>
>   If the file specified by ``init_ex_path`` does not exist or is invalid,
>   the OS will create or override the file with PSP non-volatile storage.
>
> A file that cannot be read in full is invalid, so discard what was read
> and let INIT_EX run from a zeroed buffer, exactly as it does when the file
> does not exist yet. The firmware then repopulates the buffer and
> sev_write_init_ex_file_if_required() writes it back, which is the
> "override" half of the documented behavior.

A truncated file is expected to fail the PSP's integrity check, the
retry path re-initializes the NV state, and
sev_write_init_ex_file_if_required() overrides the file.  A zeroed
buffer takes the exact same retry path, so I don't think the current
behavior violates the documented contract.

> An interrupted write leaves a full-length file holding a
> mix of old and new bytes, which a length check cannot detect, so the
> reported failure is not fully fixed by this patch.
>
> Fixes: d8da2da21fdb ("crypto: ccp - Initialize PSP when reading psp data file failed")
> Reported-by: Sean Christopherson <seanjc@google.com>
> Closes: https://lore.kernel.org/all/abSWm4wyY91I4zf8@google.com/

As you note, this patch doesn't fully fix the reported issue, so Closes:
is probably not accurate here (maybe Link: instead).  I realize the v1
feedback pointed you at d8da2da21fdb, but since that behavior was
intended and I'm not aware of a failure it causes, this feels more like
hardening than a fix, so I'd lean towards dropping the Fixes: tag.

Thanks,
Jacky
