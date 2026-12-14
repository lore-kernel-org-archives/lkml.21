Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238868;
	b=UKFJ0EV1vhiWph8ElXNCUGg6uW8fjdiEWqo2Fyq7SnE7eAxJGroLosF78uHv44nE+qeT
	 agoV8W2JQAiSs3AnL36mTvsAJOTCpWxtDphmYXbmUlkJPkNfvDDbCsU0huEh2Kz6krrKa
	 LNEgPUOXUcIRfCwjrZXHrT8MV9x8kmjRGx/7peh9tPYZROf3N+zwLkI36oKid5Gp9v8bB
	 YPkf/fRmBDnh4SRBVNkcmPnGKuclpkpfThaj9FCWqcThytwytI6aaU9qwSF6VGNbNycBH
	 MOoLQQiuueiHpRKRCI/0nvuz5oFwJ2xVBEx0gN8AvSqrgHHm96OoU5Dhvg8D8YdCasw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238868;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=twTiltOlKypMHsqI9tdLmrWOJhhGkiu+BWHa635KLu9WYsAjQiH2Whr7EsXtXhAYecJB
	 l/3xKTZMOgLbbdbBIJ2drsEcGichyeo/yN2x4iv3RIrnkZ4cPyTBzegqXtSl61FxjWmtf
	 e2+aRnbXi9RGxz0T7NK4pPah9E/S1MbdHRYqNFonZkT33zh61Tsgwet0YXopQp8EGcCjK
	 KKFRQx1mmb+JTKjgAHH8Z74uFYbfs7BRjNYWlC2tmUAIXZFlnzT16msMzTMvesjWrVqVx
	 UYpTX2VqCGFcfESnenK+vNjv3akVxujjMa5pnL9JBYh4OyMAugZMA9ADnYP4JL8qaUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="hB/G1UBE";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F441606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F441606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hB/G1UBE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XysgLDoW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797238866;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
	b=hB/G1UBEDX6oTelNJybokeR0pF64XP0euTKaJcywkUjNx8EGmWnP/mkUhnbr2pTZ9bPijq
	qyJZE5P4vr+ZiUv4gR+Kc6SQgrM7cY991vMl2Sj6E2FhCZq+KhoOQeRjwCrdcX2/Fw2ndU
	xWe4i6cuYjQjzKGWvf6tXm9zDI9IlBg=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-MRC9JevfOQ2vLtwuYSETnQ-1; Mon, 14 Dec 2026 09:01:05 +0000
X-MC-Unique: MRC9JevfOQ2vLtwuYSETnQ-1
X-Mimecast-MFC-AGG-ID: MRC9JevfOQ2vLtwuYSETnQ_1797238864
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so2192752b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797238864; x=1797843664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=XysgLDoWVzxbABnF3BQ2xxK6V0/0m6uKPDwTTjdbF3kt0V0TclKnB/mTUgSjWl+L6Q
         kCW3VcKD7UpZPclcIhHmQgrwt9GfSFX8VqdZLQ+8M8Z4VSqccmKYcqGpzpXEyd9X1e5S
         fFQDGOpwMbSb4OPEXJW0HLkqr8OyjJ0XlXKcGCvC3ut3jX0m8rueKOGedhR8Kq9Mqe/Y
         3u1+RQTeeu4erpQdLqSlc8seHX+ndTTG1BdFym82sjIF+cpRz0nC5NM2wv3yvNW9e0mY
         XS9DM4wLuU2OKQhPanA5bCyUpDHUp8tibcMqcGSL/Q2ouA4tf5HcVMTPUBMIyTsycChn
         7OOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238864; x=1797843664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TaTtph8uLHiTZBjGjh6sK95k/UB7GAC5nPlODsj7jIU=;
        b=iXTCJd3LK0FF2vCgyRx56f4eDPg3hCeqKpaBqU/sA3KaQRMnLpeUdbdFzQ6yFivnJ7
         bDcvR/iVQDLRYLyRvGXEJsXPE/Dai+3O/9l34ALCRBnrokuWOvKzVdx27oyBkoOhVBAE
         pZMe0S4u6RPyxTzxGJ86NCSBxplU9j/M74FV+ozzZmI6FcQgdFC6pAgpWifQgGmbbzbU
         QE0iqnICnxi6vtUkRC1dVjbm5U3RtDgpYOX4Tz+TtjxGgpYOiKsYyoi8QvTIAVtUFtH4
         GmXL9JmRssCwVP0fh6i+THQCGBaO4R6KOoA50rFN7pUKxhUXBIJCuH8qH3RRQ2mSKKKc
         zeBA==
X-Forwarded-Encrypted: i=1; AL+hErHFALJCDAUOAedXbo9K3YW8ZCDDnQKGzwdi+sgPT350Ux1Jijs+hkzLjXHjbgV8E1DGBY4foNiq0d7269I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCM1yhsMedPgATEA3XXcjH/8VzHggxTQf9ZTtenZiLvDahUmxr
	Amu+k+H+wyOfCnFHJg9W71dVBi3Wrux7qvL5bO9pFmrAQwX+hC/U/Rfyjs6WUs6F7zb/XvPUbFW
	5/wrgZjD/vtHHw8ttoD7zZvCPL05Dap+dRPNYhGrD/vf2GXTd3/dV9joQkEu+/QpVTQ==
X-Gm-Gg: AZFdTZenGSemU6OZ/gPNibn1vpBYBGcwmzmdc8mWKKFDpns1x4obMzaCrVYSUvBkoGw
	vPiNdkHPBZkm1955HYrlNmCWofVt+MfkZIIMDKoB5FpmDpwZDWqwYZRceNP3YEKXchznL6XQcVb
	0oLEPheNDyz3bQqzkCe7DUQOg9Sce9X9gre64zASBfn8BIRsIh9kofBPxt3iaewdyOllJhLJwTd
	M2MXEfrySa6d9llS7Iu6odQv98oKKnJA/lBu8gfGsOAFSdpSGIlyEYyyqQaWcyaBso65iFj/fUv
	ouBQgeBzT+dOobYCAaJmCJ8YOFNpBXfZgrqFvqHYGxIfC8kbIvpaR3HdfZJkAtA5qpvwZqWbdVi
	FgxM2Lwzvq60f9cO7dViJspTNDlA62JZIL7X+LmIo8mC0ShD3aF+gJHeP/cIIR+eXbRxt
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818387b3a.33.1797238863814;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
X-Received: by 2002:a05:6a00:194b:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8e983e3919bmr4818343b3a.33.1797238863260;
        Mon, 14 Dec 2026 01:01:03 -0800 (PST)
Received: from [10.76.99.122] ([115.110.236.142])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm3090430b3a.30.2026.12.14.01.00.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:01:02 -0800 (PST)
Message-ID: <22329986-0c34-4a90-889b-850e5227fbc9@redhat.com>
Date: Mon, 14 Dec 2026 14:30:57 +0530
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
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for foreign ioctls
 with a NULL argument
To: Chris Down <chris@chrisdown.name>, Mike Rapoport <rppt@kernel.org>,
 Pratyush Yadav <pratyush@kernel.org>, pasha.tatashin@soleen.com
Cc: Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-team@meta.com
References: <cover.1796710977.git.chris@chrisdown.name>
 <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <0067006dae21492b44e9862a1a4430e933bbcbb4.1796710977.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08/12/26 11:53 am, Chris Down wrote:
> Check that another driver's command whose number falls inside the ioctl
> table of /dev/liveupdate or of a session fd fails with ENOTTY when its
> argument is NULL, and that a known command with a NULL argument still
> fails with EFAULT.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

> ---
>  tools/testing/selftests/liveupdate/liveupdate.c | 17 ++++++++++++++++-
>  1 file changed, 16 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 3e5a29b070f5..f3d4589d3915 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -534,12 +534,18 @@ TEST_F(liveupdate_device, preserve_many_files)
>  #define LUO_NR_BELOW_SESSION_BASE	(LIVEUPDATE_CMD_SESSION_BASE - 1)
>  #define LUO_NR_MAX			_IOC_NRMASK
>  
> +/* Hmm, it's another driver's command, but with a familiar number! */
> +#define LUO_FOREIGN_CMD(nr)		_IO('T', (nr))
> +
>  /*
>   * Test Case: Unknown IOCTL Numbers
>   *
>   * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
>   * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> - * known command with a bad argument.
> + * known command with a bad argument. Also verifies that a command whose
> + * number is in the table, but whose type is not LUO's, fails with ENOTTY
> + * even when its argument cannot be read, while a known command with the
> + * same argument still fails with EFAULT.
>   */
>  TEST_F(liveupdate_device, unknown_ioctl_number)
>  {
> @@ -567,6 +573,15 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
>  			buf), 0);
>  	EXPECT_EQ(errno, ENOTTY);
>  
> +	EXPECT_LT(ioctl(self->fd1,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_CREATE_SESSION), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd,
> +			LUO_FOREIGN_CMD(LIVEUPDATE_CMD_SESSION_PRESERVE_FD), NULL), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, LIVEUPDATE_SESSION_GET_NAME, NULL), 0);
> +	EXPECT_EQ(errno, EFAULT);
> +
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  

-- 
Regards,
Mukesh Pilaniya

