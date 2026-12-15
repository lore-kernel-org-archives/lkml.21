Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342424;
	b=3tXlH5458Y6L9X0qmBYS/m4gvnc/lpostRgXLzf7WmLND3r0xqygKdUx7DAe4SLgE9Lk
	 kldhYna52uyjs9t+MeIKIqb61akAwsMKuNZ4FbdK4tH/fG2eFpS6dRbB+Z3BWk8dkNZ2r
	 T5TvCjm2u3AYyTXYS19x690XLHUUJVNBi3bMZ3Nn8bKa+2nC+BGynpnSnmJihzkVCLb/l
	 kY/0Ruo15YixvNK207IxfEkUHbm1fP9YsDG0+UeN/JZbkueOIEA29U7mWMFU2Y36PDdPl
	 yIigtTZxiQ5WAOqRtq8U1022q/GwiMQYz6T2bKxHUQs+5EJ2l4+KZAn8u9b8xovdKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342424;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
	b=AVLwl/WK5wzaQuUgRfyeo981+2cysQa/Mb2wUAw/vhvS3i/ti/5XnY1y3aoKzp/jhQxL
	 uoWtSK9tQiosgV2d8d74kEgp718Lqv90o+OYkMSfMtrZ5KmCzPrFKF7OauKIVBdaSeAtg
	 m16SMm+VMXtkYSduDKC79K93BAsXqFA7mwFejahdbB/zLOd0fodtloULN64D0jWw1+aGp
	 ehgMad8jOjwJRTMxTPr8DiiXV+cjNv/amVGx4ooOiw4lAK5ldM+ZHItJZVebFdUiVBtvr
	 yAlIJGUkP7hcmQJ2ls8eE8gSOtIW9Ej/Of80Lg+8qfrQi7MAmcHH5016fnMTZTYkdMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AjpYO12E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ALbL5bGu;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F56606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AjpYO12E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ALbL5bGu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797342422;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
	b=AjpYO12EQSDcnowXdtYqTQCxCP+HFhPjVPTaiO+Uk8xve2PrZ2+R3XzJPoURq8nYyokVcW
	7ZjLTJYUHWjiFGsCT17kzibjXjEMDEBZIkMAdl7GsHnTEmiU2+fOroMszP4FxYXKr1jSPP
	VrzlFs0S6BLAMysC717FQtmp/3M9Lvg=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-655-HVqXlhQiPaKJytqVEHWCDw-1; Tue, 15 Dec 2026 13:47:01 +0000
X-MC-Unique: HVqXlhQiPaKJytqVEHWCDw-1
X-Mimecast-MFC-AGG-ID: HVqXlhQiPaKJytqVEHWCDw_1797342420
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55867a4809so89458366b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797342420; x=1797947220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
        b=ALbL5bGuVcVu5lox67Y7EM0ytfxvnfKSs6NtXf94VAZz1WP73VZ1hEea2fRK8VILOF
         vwIxYB8gyXvrdkjsx1BQX1Jdkm1hqXckXI0fGDySMr9BbGWNSZfnDUGlBwhftgNw8ZUt
         yXO6fd4RZdDJXU1aEW9cQgX8hiB3gVLWFTEHEKr9wyjcK1ITJnqQxyH2+GN5Z3s/x3x+
         UMjQESmn0hTjP5IhZQjfH0X+B4EULs1fuWHVJKPbUOHVGswJhs9y+tiUeMjblNBaYjds
         N89CzNkO9hG77pADCjp+BoBs5cHCvGT4qYeonNggfLKa7snZo00E6HDgdaHwdJqhbpTk
         tfkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342420; x=1797947220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/lY9gG0AtVM7YlnONkam7Yz0UbxWQYBnFxd5otAfEaA=;
        b=0mKbUcwf2maCM65c7r4PHS5zB5CcmBOWu0zfzm2y0YtMzsQiO8Wm7YJjzNs3+rf3Xd
         mgYzJkR75aegw9oDrFF5xJdfPNa+rbc2W0I3UG3EBWUT7Z6kTjKEREzymLPac3fVuAlJ
         0N/NziwE53rPxiFdn7V911K7USLn1sLRSIDdKbOXdWXCnuB2OzvhKUwpGHDqteQR22G0
         sN55wjtSNdNmPwO5oY4YljhsSZ6ktC9fJ7D7vG90/QQketwNY6TyHYQ2VYIhz1h65M+l
         HBbxf1jsrcMyrIcoMgmBstSV5iM3Zi/wjAthzberVstBCFASX9iD3LUnwATrchFRZrJQ
         Pllw==
X-Forwarded-Encrypted: i=1; AL+hErFnudgscVRmoF08/p3F0oGHliXwmFC853p7YI9iVQ5G6MybFVootflJACFwYOCl2Rc7HWDAoGKX0zPX0VA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE904fVuo11srlZWsxwr7Hvu99IEtOTidxmurfW3H3OdA25tBS2
	Qxt/izDHOjhOH+R3oMcBfYEjQXt4iHZK4iwJSj5rgmo+AIeq7Xegyneh37iuZ9dFd/NlBPPNPMf
	h81RLh3zFIN3mDesbHGv3Fs5TEh8WzwFaRlnj/XlrN1IUcHdQXKIhJfmilvY5q/BiUA==
X-Gm-Gg: AZFdTZeIuQ6Gupw4IxaDXSbCALSgGwA1TxoQ1MjWFnLW7C7I/2qUrICjjZ6vk9XZ4V9
	gBxk8lWBvcP+C8Q2yJlyDX45WLrvvIeN/YiycLJUIDLgQFf6LMGQ/DdXzfLMmntE9dhDaRX/58N
	I8F98DHA3wyStqXY8yMAN+5umvnaWd0LOF+os+3xcW2UihPgxwPjkAke/NF4URvRdGQ4vO8mOU2
	JlyNaO1L6OfLZoDqY3uDpjCnjBhS3vvQJgV6qo+5/I/Weqz88mxZZ4gDAZ9B4stlwkL2048uYsh
	hKIv3QxLK95D/QZQjSEmdT/yu7yEFu0g06k6wUVuNzhaw03EhhuxPnx/KPeoHLvc0aELqEM4NF6
	gzL9sZ1ChNg80SAoUBZM5e25AgR/qaHximlZGxGisGpBK4hk9PD24sXhY+4gxRZAF3ZnCq/jmK+
	JVgmQSasZ7UW3pLEO8Uf6zWm62FwbukQ0R1JbGTE+9HCmuxpPaNdgcjrMod0z2pXt7F31K3u1v+
	FXrcIvmYlICSH96SsbiSbPji41jnCpzklr4HAKCG1tirnmHYsQT
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr685853966b.28.1797342420036;
        Tue, 15 Dec 2026 05:47:00 -0800 (PST)
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr685851366b.28.1797342419590;
        Tue, 15 Dec 2026 05:46:59 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657892c4csm63126266b.60.2026.12.15.05.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:46:59 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Milind Changire <mchangir@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] libceph: fail a sparse read whose receive buffer is too small
Date: Tue, 15 Dec 2026 13:46:58 +0000
Message-Id: <20261215134658.3659214-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212-libceph-sparse-read-len-v1-1-cf65de98051a@clyso.com>
References: <20261212-libceph-sparse-read-len-v1-1-cf65de98051a@clyso.com>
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

Hi Xiubo,

Checking each op separately makes sense. For example, ceph_sync_write()
can preload both ends of an encrypted write in one request. Each sparse
read has its own block-sized buffer, so both pass the check.

Reviewed-by: Alex Markuze <amarkuze@redhat.com>

Thanks,
Alex
