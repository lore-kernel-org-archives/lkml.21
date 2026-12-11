Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796954062;
	b=E2maEjm/qtrvk6JKTLuafvHVc9H8Vv//xVucP7gjEnG/F3Am0YcGLoc3NqUlzTB4o1Hg
	 2MASjdOEenq50+G49+J6AZaALyZPbYaUVKv6iB4Ab/iKeQJFdWY3jVor9H1iLzoJT18BX
	 e7rgSWaOpOJPkz3zt55Rfsj7Fqgb4LnyX9d36JDUBn28KaVU8CLy1wO4OSqkqEI6qEtz4
	 5wwz41mGb3nyyFVdZYF/Sqf8r3OVNGXEowszDaCB/TUEpVHKLxMiRgkR9GZqQYQW9Ba3i
	 3Y8jt1U66CjJxhZXm7AU/TZ3fwoUYeqWvNkwFR3RMkJGbjH+CkoHZx9wdkNb+Dq09WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
	b=rlb08R2eoH41vTp6DdxQ4JyX9CQEFHL1IfReH6WbU3muY+5LmZTQGnsSfannAXbb56hi
	 hdtMOzPI1n7KAbCe6GXIDXzHnvSosWsFz/thnDhGMEB4lKxuXWTU/5rxuDLCL/9UNH9vM
	 Az26Pe3p387ZytpGw7all8L9EnsNZ2IpS9WIZtcqrR7A7/rHCW5BMkGxzsRlDTUf3u/jP
	 xiVJmlSTp+wh+qOLamk0DpwIUsUG2H24vYGlZdT3v81otSdbz80d6cOv1rKAbMPhmRS73
	 YsqFWP0Y31d+2JKArNL+ts/EUDFeomxcV08/a6a/IOhQFWY8TiWJtG1Y5QUHtbSf5sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lc94v8gt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8561C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8561C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lc94v8gt
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-56d3169ad31so56485b6e.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796954061; cv=none;
        d=google.com; s=arc-20260327;
        b=nTxNdXRK+ZClbn2svsXZ/1wKF+mLXaYIoChVsb5ptvsDVTEtDLSAe9J9/ElP1B2r6K
         kjWxwJGe/mJaTimmI+VNgmCe8fgTvOxwT7oKapI6HUEcFfYxQAIHx5uOSLeFvh5YuakZ
         BAdlLIPx/2eIko1SCgagHQ6gdxvfQ20sep+GjgNTE9EevY6zTxcc/o45nadp0Q10BJde
         MS6nRaM2kNdnWyxqYkhR6pWCirR/M34vzdBZnE/lVFF7XRZoxOsUDVE+YO8/fH582DO/
         qrahm6xW8OMd1+c2X//YvxVpjJ3QLV1+QAPELNf7661JH5JPTHHaQ3VmYCff9MptTt1j
         cvSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        fh=OZYBtnuGk04QMTIk7/4qccLA/m3EJ33mZmVoUtrRAC0=;
        b=Sib4eInRhxbVFifn3xJppaVS2AlLMvombPUGsu9Fdyp4wJt6LbuKKpOfSembJHK3pU
         qlJmEFQyYAp0hjj9Lvk++XUBDKWVWGUCnqZRRyA5sMa6GRb/n3zx4/AAfV9chKDeFaz5
         xj9X8+wLxKjON/prFdEz5Rj6yw4ywLDG10jDj83RZPt8rUfk2GN84I0sCpwlqdRA707n
         MFALSwssHdxU6v2KbmpXrJN2XO7+rCpbEJX/EQjE4DtAcVU00ieVXqSsTMb0vI2fdvU0
         dVfoQX/OQzG8eHvA4LtwqLktjpXuwU5L6m/Q0PKzCJw9vcw7O60UZ8tvmS4ppeZtBYV8
         zAKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796954061; x=1797558861; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        b=lc94v8gtAV31L6XQbWbcj10ROevON+rofSXu13JHc5Rg+2JViQePRQvMGJHZMNrpYJ
         d+92uzXik5fIaQVwOdGJjrPmGrM9elJ5J+OdiYNZjT127a/Eu/2tI41PEGR6UKG2GTfu
         cz5AbtbJM4jTU/eEszLeDiXBW8cexBTickk0mu6yxIxNb3AEfDrM/2q6TSRRN2Gc/x7i
         6yukiIa3RLxZU3lDWlFpRZB7vAUV2DK9eIFvBD+8leTkBEwdVz96T8vTKhFNFlFNkzl8
         sQmVIS9ehmf6osJxsxMNZaTVQ5IESnUOmekzvmdQnNjEJPEEq0kSypxlbXJwne4yJ1+e
         eA8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796954061; x=1797558861;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g4XaHCMkMPmn3tex6Dg9T8oURL0R52FCL9SaThfjia8=;
        b=2XybL0k2xtaKDYqnZjnh+vx8fBwLUL70ZoYKSVpjSTFSvUBdVFqh/ETSGpV5Qim2RY
         A3rBqa03mD0kTpHroJefTDYCoYPtimvNjfKDhpNc0jW8XaAyk7wk6OZvIueggyIZVfFP
         PVeSJ0UI48S64udIgrWR0sdfZ9wPc7/ZKDBt9MFBkEXPqnyK7PyLNIGIW2Ocojti99gV
         6M1PeSQnkZyvvY3iBjwiinrc0SeR0y0awrTW0xwvRu3YxBtenrSn3KuTanmC4ih2lHDL
         UffhDtWIssPdk5iDGMa12o9pf/dsO76x+S5RzMEqEi8JzRb+fSV2liqryc9xO/MTARTa
         fT7Q==
X-Gm-Message-State: APuU4Z+JIziORG9gEUWFUNF6cWcufmXszig+n5Jl2l1F23egze6sagwK
	ixAAU8Mj9YwpEqAwWSizmcBsG3A4RbwEtT0ERi2UYJKjlP1GrOGUKhnA1dyRxZf+K8mMU+XQADC
	HqexlM8MefFqdwMSESSaaQKvX5eZGnkYQM5g6H4Basg==
X-Gm-Gg: AZFdTZd2mubO8rUXO6M0bInZc2L0IQ+SproQTFzJyOIm4UFl8BYaUy3/Q+1Sipp3qbT
	0c7A2Oak6pDk2cW5eM3b41TRFOOfDSBlDy63MzbvZS4lSFuPGGxOuqIP3/VL2KsgRHY6yUbKs5R
	ry2M5PGTsIMyoQMvRmDwwMTXkT43tmYIGe6hnJeBYun1zmS/Drs2jtXhB6b3lp6hjwYmCkGQjxO
	Bh0jHrLuRNFIxFPz+NBnV0XqAVWi/eS+h8jC633i9JxCBjRSXKWk6LRsY8cib7U/ywpGkoi8Nwf
	QvtyXaR1d0eM/35nukxKRmC70MGkA693IR3V7SJ9nAuk9f3Qx5a7eFZEoeDEIfIcvqLt0bmNCjx
	Xbsc0USGvqIkBVFL/TfheGYjwODUg8RsCoyVB+ZFKGfz1F7pb4vKy4NZvr5GlTnTFi9ZVRkndlv
	/3c6Hzrnay/jTh2/XqiZsT+7Wc0S4JIp3HO4Dn1DXCQrCDE5u6ADYH
X-Received: by 2002:a05:6808:5181:b0:4d6:90d4:6bb with SMTP id
 5614622812f47-57fc635a3admr1244678b6e.45.1796954061384; Thu, 10 Dec 2026
 17:54:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 17:54:09 -0800
X-Gm-Features: Aa3M54pCua9SEU-0s_e17FL6wQ8XcmNs1tJZXfd1Am5UX9JoIbX3uegXSVJrBJs
Message-ID: <CAGEkeHeStaV2ZMM3xbAG7Q8DSQaEwTbs8dXvKb1ELh7sG-9Thg@mail.gmail.com>
Subject: Re: [PATCH] usb: gadget: u_os_desc: fix heap overflow in usb_ext_prop_put_name()
To: piyus@iiitd.ac.in, nkapron@google.com, gregkh@linuxfoundation.org, 
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	andrzejtp2010@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 08:19:00 +0530, Piyus Kedia <piyus@iiitd.ac.in> wrote:
> When the USB host asks a gadget for the MS OS extended properties of an
> interface, fill_ext_prop() writes them into a 4096-byte buffer.  For
> each property it calls usb_ext_prop_put_name().  That function converts
> the name to UTF-16 into a slot of pnl bytes, NUL included.
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
