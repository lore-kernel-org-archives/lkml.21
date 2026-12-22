Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797966736;
	b=wCxqk9G05UbDWAhgtSx+PTEF+MZ7jksgzCz5rYDKA0yRHr7s/0KX2aAYVaYt26TTMLac
	 lpAJt9OhpkC5bSe15EAYwLTajDAeb7BuoiMTdUr3HmitID7chilUwsSlsBW8QyUf892F6
	 Ktz3sbtBoHKBIZYRuUbnu4/u+Ji1wJ+NnmqJw/k9g1NBe+uPHuAfZeqxca24BR2YILOcd
	 +xB385RBmHnGxmcnhweZB2PD1ChaVsZeD6p3UpB7H9tuzdj9j5dKG/XF39YCEWiTFnwJ5
	 d+Ei7klnszAPW34Kw2JczCoA+JjwGn1LqFevOcdirmIeR9Pv+781NwQ8mpso5ZTlBkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
	b=H0atOABoom8PutoWtvOGisyJwkJnIfwxpyo1vgM8yCQTy0wmfjtSeqqfmJalcHqRDUXz
	 PYyYxWZQckvGrVgceLbvzxQKbk/5t/qZYifGF7U4HkTXpzo/G46eg9bhDU9j5eqNwCa9M
	 6NAFKhNzSt01WKjuMnxIbRzpqKS6Znv1yhsF/Qk5yc2y4Bb6MW80KXri+7yPVPMBDkVtm
	 hgs8DdvFirTaHUxJZzRLFyQGsDbklPmJUThuLww8t/Wqaeq4WVtigDpxurhrmfsv4QXN2
	 S8aJNSto14FAglOTD1JY54lKN3VWNAUBC/bbt5/2gD9ZMpbTt1vT07DYfskky9bfnaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugXH+FqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C084606A685
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C084606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ugXH+FqW
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c33b8374ceso3073771fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:12:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797966735; cv=none;
        d=google.com; s=arc-20260327;
        b=syexZzjoKVKB9RpIb0TdwKoecDq/+GzTafCyPxe3m4Xcf3Qebe6bJ4O6VdYA+ZHTtc
         heSJTClGIBjwdhbDj3riCiG8bK2k5BROpi6ucMcrj4OJ1k61xVxb9nzXfsNF82cUfWA2
         gZV+WIZbl7rzv+bMK6DonBr5FBQCasHFTsGFakC8XnGpbbx/Ch5xhbJfXAn6RLvO+qO4
         2kj9IBNjvyH1lqtD6ULeXWrzNGVDWnXatLYu9mOCwhnG7DxvLCuOnZPJ1T/Erh4tEWzU
         kCdw36pqvUBSYT9FqBMXmlQyVysKY18sXlrU7FQN8bm/Wj5SU8nagSrjfT2AEHKu6Jo1
         0VIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        fh=0VUmVY+Y3wdg9PHUbRRmt931Boki988NIDjvolbH6c8=;
        b=nuoZp2tlbC7V7fLf+Erp6I/nAqBxoKuGujC9ijjiuYLacgxFn5z+vozvPwt+NyI6gV
         HTJTilBtodIVqlcQqbk+2WrcCGLyYztHRi7JIuUVebD+6k+gl+MYxfKfglZelnZAA+24
         vE/qxK6fsD8Xr0IXIkPz8IL+95w2MO6oA9q972jXQvNu06AJtIKlGn/+2vr/AU0SER/u
         LVnkcSk3N4xjMOSHRh4Uhb2CnKHaH9Bfsttc5zuBZkMAytr05GTZRWAjNBskXFN5s8pI
         TfV5vaOzzL7Q47R3Opd3JF4pFS4EN0hsAIliurM2cj+cruUjJzyPYl4HWjhbRz8P55om
         xFNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966735; x=1798571535; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        b=ugXH+FqWa0O0pjcFtuNXFf5Bt0XdHvn/06Mkl+dRrmalaqVZlWV7AxeE+bXSjikTmX
         V7k7IsWtC8S68kR69z36j2hb38y5qWoI82kHZosV8uJan1IwQVZ0oRiap2vq+Cd8RU+C
         5Fb9raAtpL2EyzjgtydUoUMf3QgErmkhlyH9BEcii49Y+uAD5AJuZN9sQWDTn2h/LI3c
         6QyjB9N4T+U0K6JvM9zVgd5ezpYcNls/EmgDioxUONK+tzt8yNJoXXk6QvMruCm73aSO
         2anWTRhVQor71ivOCKNcY9Kfd7ObgHPj1sIaUDYJMy+39+yEgchLpamUYUhV4GI/5QYP
         sSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966735; x=1798571535;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A27IhC6CSAr0JkQ/Bzn1eZDixvMAfbUeVFGi9st8IjM=;
        b=vax2H5bm5g+cbEjmds+MF1c6znivWIt+95grrA4A1i8EK+wgiBtIt67yspV4Bg9NyN
         2mv9RuvjPm49hrpw4/2R3+c8drhFMcdgh29YuKi0qY0hCxiATBm8W4AleK4mxTXrHcNr
         LTVM6V1HBk5mmTD+j9XCqtuxL6xzijHHlygijjdRN+hUDeQmEa5R9Z1ZusiT0NWko/yz
         naWzDeQnqIvL7yk8xqYoYFTTVRyrNK10tVRtqaf2Gb3rYEtBZwqsK3CvzxBlhiA3K9n0
         +LD6FrvxgQn618VXI0R0dw/iTnzkRDr6Ca2y58ukilZWaJuFduypGC132egvtO9Kss5h
         T8Ww==
X-Forwarded-Encrypted: i=1; AL+hErENLoiNE4i+xtZv5R+DMgt12u4zPbV/tH97iu62Q9gGrCvHrQOufzyY7FgDTlu/LuvAhl6nWljQclzwn94=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYwjMAgn2b7qPw3gQkUzdSLX6ZzFtmcMB5qB4T9WYDHqG8oyCF
	KwtXzw9GN/SDS9ceD63bmLvCiy/tSDySoIJj349sB8aWnruc8FwIzwyAzAK3sr4q/FHI4MetnGm
	jBU+hZkFddZGVjWNkWqzgirbQuSzJvJU=
X-Gm-Gg: AZFdTZdKpA/S2g2vWiX87F5WkZjpStmRBTH3luoiqKzvPNjsDl+u5WO8aDWxrZpGRK0
	IKoKpiHXbg+3Qgv4//yzQsC6vulr6FZ1J1ivicXte10nytoNBxIFTuEfIZ2fP2tIXZWCmQFdXxU
	t+2piLBR5Dy4UHfUhBWdFFtuHETm4eKvNU6BbrD42Dz3KokXCVS1lYgZDNWNVh6HQX+WQRa9OXi
	/OyTD33aOg/f3Hlmqu5CLyn3cOc+r5arsU0zjSIAsbK+F+Qg/NlMH7LVyyQVWnC9B22Xl9DQDZc
	qoJfNzUuOaGN/5bfCAuhf+mD0ObnHJZFYscx2K038qf1scxlXaZGp8+4lYRPBcVp/tAGi5ZF688
	GoRehi0+qYKt/1FI6mlyvausbKslWAHXaGG5bh0W5wf4OJO6fL4JxQHPlOV3388CynbooWEgrt8
	+WH5m+t+2yUftjQcUFYU3TYAwP6Mgvh/DBo6g=
X-Received: by 2002:a05:651c:e10c:10b0:3a9:decc:71d8 with SMTP id
 38308e7fff4ca-3c25472b784mr5154911fa.20.1797966734426; Tue, 22 Dec 2026
 11:12:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221030820.2624632-1-jameswidner2@gmail.com>
 <20261221030820.2624632-2-jameswidner2@gmail.com> <ff417391-c94a-8388-18dc-ad473708f99e@huawei.com>
In-Reply-To: <ff417391-c94a-8388-18dc-ad473708f99e@huawei.com>
From: James Widner <jameswidner2@gmail.com>
Date: Tue, 22 Dec 2026 14:12:03 -0500
X-Gm-Features: Aa3M54qg5GtvKYaBjutnIgXTh8i4dRyJFXTFTnHKZsRZAEroHzqJ2T1hye4oNtw
Message-ID: <CANY+HFf=5=tURnt7Bo=ayPVdHgh+4Yh4+mSLTCLDa4OJGx7C2Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] hisi_acc_vfio_pci: Only restore migration data that
 passed the match check
To: liulongfang <liulongfang@huawei.com>
Cc: Alex Williamson <alex@shazbot.org>, Jason Gunthorpe <jgg@ziepe.ca>, Yishai Hadas <yishaih@nvidia.com>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi Longfang,

Thank you for reading the patches so carefully.

> In `void hisi_acc_vf_disable_fd()`,
> a line `migf->match_done = false;` needs to be added.

You are right, I missed that. When the file is disabled its data is
dropped, so the result of the check should not outlive it. I've added
that in and sent a new patch through as v2.

James
