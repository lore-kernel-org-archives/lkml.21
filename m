Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672054;
	b=Xhzjn7Wk15KFxAkFBzdXSJzZ1+pK9XAAS0TpBg2AhrmzEobUxfBzbOoGSCUcgV5Fw6J0
	 WPRnj7oTHRo+u3US8fKHEip1GEfFzEdBrnbSG9qCtfp07uWHIP0EYaeoQOuTCzkZ3XLcB
	 C3E/w2jRL7/2CNfqdYnwUw8AGcvE/S0Nk/E0fazVMJ/AqXZ8tzvegWEQ6TJtYpTmp2hil
	 tfyDDW3BM8eeGWkbgMcAvUZk3Fs5fVHoUQSJzAstIo8/P6SO3hFmtRr6FcHTTCz0KHGQU
	 ceAaO9XNTgLTk3CwTkP5l0g3mjkzyob6j9e/C3yORI0EIiX/7394EJ0yQNVJ84rNENA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
	b=xIwXHo9hNRH3GcKv/xBTWecAGWzD+KlwvzbYUgNhlJtt6Dhx6x/VpuNxifcu+Wgk7Trd
	 k2H2f5A7w3lZRcv1c0YWDVM0f/H4FN4JhYjbZwR1KInsVTWJezlYLpQMAgWCIqxKIj0L5
	 n89Xcwvng3Wetfq6FM97qFa0w1llf1miQfJqiqEbzVj5PVxMd2iGuYPScZn+AXUlPZ88t
	 gowaKfWmqIvtHfQmmyRZgnntuDsEIh/i20TH1WrA6F9BPQ9BDXAq8lbum4pHtc0YPmBEJ
	 mD5Q+TqqeF5UEWzX3FbRsuZnw0vTkxu13TObLxQIpxcf8sd27vcRoKMayoG/szdATaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F78606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F78606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oKLIsDPC
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so13240075e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672052; x=1798276852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=oKLIsDPCUzaRIOsPet4X12RElJaTdhxX5+3yu2MGfa2wSOAc4yxHSXRV9a/XoiDJ8i
         T1FSidNnuiZU8LFSH9ghCY3ev58Xcq8NRTiPidlj5MVVQMAn3mfMNbHu1BIZvWlLqcZ8
         hvup1lLyQ9r74+zfvgDT88JCpZrI+enyDzKubxL6xaw2AI335UpGhRIRBIzUcoYXs8Bf
         5PoE9/Y6VozHQ4EgZEGz6dODhJY/qAuG9t5pV4j80XWVzHvPMqQAHJjyuFIYoxbXqwlC
         LJ20A1Vv/n/WhU01lZ760vDtg+i3n3WjZtIPUR6yAP52WnsWvdrLGV9HtqRbMobh6bun
         KCmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672052; x=1798276852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hiDbRlF5PSV6nqzs5towFGTqEcbfzcKGGc4Kw8X+MVI=;
        b=bALc31C0mM4qaHDeY+jygrRZ78JPzWzVgYUKDUncLRlBSIUSi0PNs0TANFnPUFxLzi
         jCAVOfDOXBnBgWMPT5eMhwpbK+IwbIkwPPeLtRZuB9wZVBxK0m0jo2mnrrGXmj2TqDzi
         JJ3xp8llAfc2rlOD8WBhk5oGdzarimXYm2GbTjlPEg1U6ZxZFyx6wAnAbWhicYlk63HD
         brbVJhuGD98Qz6+oAB1s1un1dCbMJr9L3UID98Fxk19LHt4otl/eU08WYs/EP4Pi5HC/
         9PvLPeIefS2pIAM7T+8hJMW92Y5RrKu9GFHKrE3tVJ1tOzWqEmZfQOtNNBI6fgAkKGkM
         JgXQ==
X-Forwarded-Encrypted: i=1; AL+hErEaCQgybBaAERWk5n+7J/D77xk2nrWMxdg5GzH62xqjDQlgCPacN5UFVLZPhjONOPUGB4upPyH1houABQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRgTJhNREQyOsuGkmV2X69WXUtmDZ5Snc+D4rPJf5xnBSP+UOK
	fe5vI/sRPVukJivJGV40oh5VGOPq0tXBXs4iYKFkaZbp+/M4149E8lv78T3QoOkKgps=
X-Gm-Gg: AZFdTZfUhmrwIOUfJMe2z39X236hU8ajJMnJNJC2EotBhYHO1eCbbTcEg8at0VR06+4
	V/JZy3fmNFm7xrnJRb2jWRWEDmtmnsJDZ6Ot0zw/f6hPfIEkOEqKwB/BrAPFDL9ey+v/eeNiG06
	DLzIfjMCp6//11gXwnbFClBnaCHKrt5MhPPTprLx2xoc1FxkthkprXJi8jWZc9cHgLALmNdkMk2
	Bulsqip8vFSmx899d7ZWt0jNqTm+jDMozPoTKGF3o3p6YhZYReI0wKtaLVklK0+TD8E2qgBrA9z
	ejLcCHb6p0YH9RK5+OURtAPNdxXgtB+yhvEe6ynMZ2ap3uOAqgRzoxfB5GZLUeZkewXMnRDUXCD
	AQws3cwjfd34EWp2SC5s7/MSxa9/36VShpVArnykujTSvbfD2uZS80p599y9r5iQ0fwyRVEOLX0
	alzLMYRgi+e1T19XJIg/yTVVqiac9htEA3tYh+pNpOm1ecnyYwSl83Jjlx93qKVIiJIBBJK+ber
	BgxnFQdXnHM2VZ4xXG+WC6iqHyS9fJz/6N2xCY1qVh9CKHimbeZNrdjRfOzNaAZ61z+TZEPd8rE
	cf0jN2XhXctpVsxj2jbKOaD06XAQ2wC104LU+v7FS4eE3iNCFMiCdk97bkwFqREP5y6eOhHCNTY
	Y2amnfCTkGcgwclkaGVmDvWx6x+ql3dKTp0o/HnnWDkvOiVcqXKS6MdsPwwl50bo1uovgrYz/q3
	P2mQhVfHE=
X-Received: by 2002:a05:600c:46ca:b0:4bd:5d98:ad68 with SMTP id 5b1f17b1804b1-4bdade629femr56984395e9.14.1797672051766;
        Sat, 19 Dec 2026 01:20:51 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50f456sm7977775ad.49.2026.12.19.01.20.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:20:49 -0800 (PST)
Message-ID: <574535ad-27db-4c25-8b5e-dc5bdfbe75b7@clyso.com>
Date: Sat, 19 Dec 2026 10:20:46 +0100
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
Subject: Re: [PATCH v5 07/51] ceph: don't take over an existing inode for an
 async create
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-8-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi  Max,


On Fri, Dec 18, 2026 at 01:24:41PM +0100, Max Kellermann wrote:
 > @@ -929,7 +929,14 @@ int ceph_atomic_open(struct inode *dir, struct 
dentry *dentry,
 >  				new_inode = NULL;
 >  				goto out_req;
 >  			}
 > -			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
 > +			/* the number is in use? */
 > +			if (WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW))) {

The number comes from the MDS, so an MDS can trigger this WARN on
purpose, and with panic_on_warn that brings the client down.  I handed
an async create the number of a cached file with a test hook: the
create fails with EIO and the old file is left alone, but the WARNING
fires.  A pr_warn_ratelimited_client() naming the number would fit
better, as for the other bad delegations in ceph_parse_deleg_inos():

	/* the number is in use? */
	if (!(inode_state_read_once(new_inode) & I_NEW)) {
		pr_warn_ratelimited_client(cl,
			"delegated inode 0x%llx is in use\n",
			req->r_deleg_ino);
		iput(new_inode);
		...

The rest of the patch works as described.  On the base, the same test
takes the cached inode over: reading the old file returns the data
written to the new one.

Thanks
Xiubo
