Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622224;
	b=MgFT8AeCxDhpMypLuZwQg9sBnrjECK9y8TGyjgm9erGZybKTRndjRoIhEEH6y/BZ4qnT
	 ULk6AtKZkobdCg/EIJb5HyMWQKJxndkXxVFE57dHKkUwtCqXNshlADIG/sf/ceTUPMTP5
	 jkwDCrU5q9O7TvBtA+0cv85Zl3eIFHSOc9xPlvAGGjOgfaoyU6vu+UiXIKGi26rPLx8H2
	 tHr838aJ5bQ9ueKaaRaHAVAjWd5gg9KBru2zFKx0fkqcXqGdC4oZGluNNEWr5tqKBDmAm
	 Ghi1HvWIPK7cc8DyGtXOY5gx7w3Uk+C5fTQbzfodn8Px9t9SurZ886azfn+7rLQ1RnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622224;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=iIej5lfUKQOjl55gojepp2VfwU9YbcDjLkt/OsHO6ImH7wWPb1+GFYjwmi70+ijguyPc
	 /5yHySJm+rpp90dsbEfhmz/D+U0LUDUgwAyWfrA5rI7IcTVgy5cXu6v2v7S/+01yPtF8y
	 P2VeA8iOdd0C7pNO3nwnnnaa+MkB0Rn83wcCNqMoQQWtzglrVFhl/Q+9BawsDgdtZuCKf
	 E+N2GlOHLO7hDTGWJ2t3Q1HClxZwaHfWf4n8o/opRR33uWq27rbWPkd7klh07kZfdZG3O
	 qGyqCPi5OjRU6XaIIcvd5yfzufybYmcC2M4nZQah4LJJgoGCNU/70YzWmFMc3CqWDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891C3606A688
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891C3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=feJcU1Z7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rsxOTa69
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798622222;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
	b=feJcU1Z7CMijh2kNAuPbV3TWsG2f56bEB2qBs1eiRXi28+u/BjQyzw41upCL48ZvDm2V54
	KT6e02i0BezzOIxxexcal9dtuKmshErSYPBg6qJZGdOB2xPIzNH+cGjfbqWdutQmwWcH5D
	ngVfF+3mOFQHlbtnW1DQA18YCHK5178=
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-7WP8kjz_M9-LHN42ekLyLg-1; Wed, 30 Dec 2026 09:17:00 +0000
X-MC-Unique: 7WP8kjz_M9-LHN42ekLyLg-1
X-Mimecast-MFC-AGG-ID: 7WP8kjz_M9-LHN42ekLyLg_1798622220
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce412136b8dso4492174a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798622220; x=1799227020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=rsxOTa69PBS+t4NPAqb+4/ThLehv7JShPyx97jKqpq4lIDcefggrfgitDsuKtyYmMV
         Yo/JQ2ilNSTG/CkwhAxEnmlS4CK/G6LMQ8TT0GeGIYCIMUPiYeZ9ua7tTzcB+PRgSVMd
         tCzHHIrvQgC+J9TKsUeK8g7eQ2VrK0TSwXMwQ8QeDLnVtR+5FPXhYKeY3hTOZCpZLojZ
         kB2jlL596Sy30xEMHWCRCG/+EinTt6DOIVL+Rgtn0lEq+fCobtNrf3Ty3/5JcABd6rvB
         ZqubcmIzb7PMfLPdG6+m1tOsnu1479+L7UwgmdKH8xv1kLKxWAwGTRskQiEK3i9RrTeH
         cxDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622220; x=1799227020;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVXsmZJOthDRXqQ3lbFRUcMvksdA+ujfdn3tjyXvKTc=;
        b=v5hk6E82mUEEfUr8xJYADrngzodx/tDCuwAFe+u6ZpPilHitqBuNCA5G7vHh9N7YQB
         4IieQFglXOEsGsZUj5uYTJPlmeFHAkVNs0eRKZtVQ9i/rbg3PnY6tAenTqmkUnw9V4rs
         lUDQIkJQGpn6/7+ZrOEAzsKqTsj5w+gkp0vb3tzib6tMZvJUUbpiFxXObqolt/VGZask
         GU5YJjcj7LqBF/Mvx5MmfKG/gJaywpLR0rQs4NEOjEcyCsexkoabU8zEGWKBzEPd/j98
         dtlLeynskZwx6NZ/dooX2iVrT1Y0ZOQGFnjpJ0t8B8TUSOBRByqFqglqvn9qVqyy/hyw
         HHLg==
X-Forwarded-Encrypted: i=1; AL+hErHamkr7Y2o3KKYerJRDkfkxTXbPMklYMysEk9FSiZbtQqaHJHbrbaWY5pUUlyBOzpBx6mvOeN8TMQNLyI8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF73ci6xgavj+D+RGWWsy0p97ZFVYx83IBPnqQN0YsjxFp91jhL
	32J3UsJGEMepAHvQSFHb/M87vgXiw8mnTVWQwrY7+BqDIa36V7wEOLm1vg9f/TXXCKgYPNpj5ms
	OdcPanKsvbhAQfZci1AWpKntz82bC4Q0Pl8ZodNN0qFjhBLq3Id4B+a6pRrFxx7bmTg==
X-Gm-Gg: AZFdTZcOBjaCXEUvYXkMsNDN81uNyIYxb2QYhGbAhjPIko+zj7Pm2STEDlFtSioAmL7
	4o0chVHGYBQ04O4Z2xivqQxKSIQKv6rhwNRgC7GOF7RpNV2VU1u5CeJg0iTl+JZiB2uyeoAV99X
	nrIIIo9DK4grJnQJPRQAsI52jmfC7Xl5LYxoeHQg+Yw+sXMCegH3P7vTKsTmn1WURBKS/B1kBkd
	1lWID/RoBB2zx7OQNZ2Y7tKh9alwVjZ0z0kWdyZTG6RNQdlYbMi2cytC79TDDWZth+SSidwdqKj
	PLry2SJkb8AxtSsbGn6oIpU4KUuxDnqMCaY2c3pnMsSoKuV4xTSNyb1Ps6rEn9vPUXfLam/0qeM
	FAKSofZVyY9haMMH94IlLBj1kRDZR0TlmS4PT0Sej6urQNgz9vJtIFinKz1xJhXJbd0Cb3BWru2
	j7suKXUYlxGubuAyZumhNse/51DikbttLXva+pwAZSHcPcYQnyLWqpFyg=
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352702b3a.47.1798622219745;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
X-Received: by 2002:a05:6a00:4c12:b0:8dd:856:c8a5 with SMTP id d2e1a72fcca58-8f274dadf1emr17352674b3a.47.1798622219306;
        Wed, 30 Dec 2026 01:16:59 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:49d5:9548:e34f:8f57? ([2401:4900:1cc5:c01a:49d5:9548:e34f:8f57])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm24893122b3a.37.2026.12.30.01.16.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:16:58 -0800 (PST)
Message-ID: <95ac1b67-5ee0-4475-8148-abff90c3b957@redhat.com>
Date: Wed, 30 Dec 2026 14:46:49 +0530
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
Subject: Re: [PATCH v4 1/8] kho: reclaim the metadata page left reserved after
 kexec
To: Chris Down <chris@chrisdown.name>, Pasha Tatashin <tatashin@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, x86@kernel.org,
 liveupdate@lists.linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
 sashiko-bot@kernel.org
References: <cover.1798561164.git.chris@chrisdown.name>
 <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <39349d86eec8884abdb57b536e71d4156ec73f30.1798561164.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 29/12/26 9:50 pm, Chris Down wrote:
> After a KHO kexec, the new kernel keeps the page holding the previous
> kernel's kexec metadata reserved for as long as it runs. It only needs
> the page once, since kho_in_kexec_metadata() copies the previous release
> and the kexec count out of it at boot, and nothing reads it again.
> 
> Free it with kho_restore_free() once copying is complete.
> 
> Tested-by: Breno Leitao <leitao@debian.org>
> Reviewed-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Pratyush Yadav (Google) <pratyush@kernel.org>
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  kernel/liveupdate/kho_core.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 055e0fa3e604..22e4d11052cc 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -1826,6 +1826,8 @@ static void __init kho_in_kexec_metadata(void)
>  
>  	pr_info("exec from: %s (count %u)\n",
>  		kho_in.previous_release, kho_in.kexec_count);
> +
> +	kho_restore_free(metadata);
>  }
>  
>  /*

-- 
Regards,
Mukesh Pilaniya

