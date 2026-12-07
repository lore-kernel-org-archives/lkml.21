Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654458;
	b=SqdRR88hUbWyVFLAQIlggmKP4Pt+OiMDfOPjOhQJfZG9ZGwN0zV2zhUxxG5CSFL5s9wx
	 cT+78n324MzT6rFz3IhOAaukGgVbxZ2kYqQUzBCqZt3WVd+9M6l3r12lRDu5ZdFbG0z16
	 dddjnfO3sONJlhbXUp0G/LmGgY+LRdF+G4blN3+73aDD2d6crZ4un8aLO31nzFlIn2WtV
	 B7s0XPd+e2hWRPIWHO0vMLlnU2z82IprR9+E4J9mpLcTr37cpVLc2o1W3mbSxGGYaxCv4
	 OGSMlwPjMZTYSDVIrIaQSbF23woLCi8QE4hCDOTE98RM999AQAQZXROd+G9Jr1x49ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V/7qIf2j9XZYy/TuKMX6koy9xZXkMdeW30eg/xuliHE=;
	b=JXjmUFhMTG2pQ6UqLqaO+cggnUDdkIBJL0z8bbvRbYnho0goFuYsiZh7oeK3J4jRlyiC
	 Qn/CIXYe1HF4r+wXBGw056aCMp1lfmkCxrwWHc1A3ol696E1Q3hdVquk8s8AQslq+nkXb
	 Xsb2CUB8ICZmkA2yqCcVAFUUjahnUO3alH5O2fD9lepYcMDb3GslKlfrqcIA13ExPGvQN
	 ZSy5Y9vhZBdOYMBcniT57WfHdIsonUH+O1Ht5xwP/LbdOiPd7VEWWztnAQlOmXltMYAFI
	 oXr9WOJP1RwjuU2edl+t3i9f9q/V1JKlSa99Hp9ysH6v/EUQgGj6Jc9PKfsQoxHOprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REy0nCRP;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096C8606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096C8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REy0nCRP
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2efc8c9ba9fso17933455ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654457; x=1797259257; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V/7qIf2j9XZYy/TuKMX6koy9xZXkMdeW30eg/xuliHE=;
        b=REy0nCRPwXnV6sXUcmwKTV56JRdFleQAChxfmDaTvwiutXyTt+okmUMRj49RamCqxF
         A5TsgTxkp6p3fbVtBCu6yQwfSd/wX8md82BViel87USKHXTPi0RuZj3gUFnh+62zQdUV
         YmJWpXZ2uederPQeG7JCkdK6g2Ey2NuYUcDe5MAQMP4hUm8/hSCmv+qbceowZofEL8vX
         9SIdIidU7Ej5U9LYdJo/wc0Bss0UTjkway9w0tSmTO7QnsAveHdkVf73y/E3MLZ55buD
         HjSc4RGjvq0j5X2JyijWDDxnKeZMGM+ecD4VZYHi4sL/lJx+j2rTtUX5nNLurYdzzM1S
         lgZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654457; x=1797259257;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V/7qIf2j9XZYy/TuKMX6koy9xZXkMdeW30eg/xuliHE=;
        b=WBv/0xcqq3VcezZ0ooZrpMCnBEpbZIWg+9ucFMZahhF2X0nwxmNezQfOz8/Fd1hBq5
         2kEao49g/uKhiXR55lE9RYNVLmbrovBuAWJdQ1CZxqVceoQADqP1MgfICsmLFSkLeeHk
         AJlKDs126pP94NVaVlcq+zQlcuvUqeVRmIn45zG0Cv2XJi0FUMhCZLlGeBv79EnBQa+d
         niFXcpdN1Sc/sbGeqSqXopN1fOxFZcmIcbh7+vrJYh733sgAKO+qReUV5nSh9iPL3IcT
         ABoznPFw04mjnY0lLpd9hvmdnSvfl88ZR7XTGPfAQkjalt6a514XHtRarCScMlvp9u9n
         e6wQ==
X-Forwarded-Encrypted: i=1; AL+hErEU49NV8wdQwNPtLRCQWdUAlkiPCiYBYC0SYdxm2R92zh1fcqBJEtJ6Uhxj5tuf8ugVbF0HwU5Y+y/KH9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/QVtFHAxdf2CoZ8NF3NCpAZm1HjRZ+KonAZM7KSO4guEv7V7a
	D6hm9IgD9P73uwCjfnKBfMZuNPOW8IUpRCuN35RW4BeiZp3/LxSxaPOrobekuMdUH3VR2A==
X-Gm-Gg: AZFdTZezRW/VNaj27GI5BJD611emKRsRVPG5wZ1ahlzBDLDRR9Q4CzldXKYwhqTqwdz
	NlGycNB0QDP8WcE87M6HcetpWMJZZcOqVCdPYO0tOUVEKno0YRIlHTIfrS/SaLnLZ/RxqWPk6O4
	fJCkP+ikWRnWKcQq4HhHxtYm4HPfzvpQXlqr7QybX1y6m5MzlJ/DEYAFqfQi8wyBDcMT7UfKssZ
	ZP1ykexJDrPeVLk/TkDZlnFa/+/GloLi7ErZR2n9KXZoJHRuJN9mQkznyzT+tetEzcKkqs53nNz
	kq73g74otl3IML62y7rS+0MZTaS7m/e9Y8SilQNWxYQOzFRUKce+5lgQAFLCxxsaRxkBiVRDT3w
	Qm/449NnlCEv2kFEGN7HZnn4plS9KA3/EDpBC9DlXDZVRGWKZWYyDn/3kbTtpIxh/dSfvFwEVZz
	KmIZL+M0uSoleHPgMmhgBqc+FTd5nqKJoCZS1wHDQ+xeBxuLWhhAVhx+KiDnM5y9I3NtmA71KnJ
	lCeBRCS6e2DbLk8fyRqEqtp2dZ//cWHxLPVdEl6k0zS3MzkhWwl1vOLmuVsB+2MvwC3lP8SAdvu
	mGgfUywQDIOF6/co9YB2y3NaQg==
X-Received: by 2002:a17:902:f60c:b0:2f0:382c:5597 with SMTP id d9443c01a7336-2f1ba259cebmr92371515ad.62.1796654457202;
        Mon, 07 Dec 2026 06:40:57 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:a53:3a01::663])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fac23sm52583995ad.18.2026.12.07.06.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:40:56 -0800 (PST)
From: W A <waautomata@gmail.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	"linux-btrfs@vger.kernel.org"
Cc: Dongjiang Zhu <zhudongjiang@fygo.io>,
	David Sterba <dsterba@suse.com>,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [BUG] btrfs: zoned: btrfs_commit_transaction() aborts with -EAGAIN (-11) when active zones are exhausted
Date: Mon,  7 Dec 2026 22:36:31 +0800
Message-ID: <20261207143631.18330-1-waautomata@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
References: <20261206161017.50644-1-waautomata@gmail.com> <51050f1c-5677-4ca4-afaf-ece6d887397b@wdc.com>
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

On Mon, Dec 07, 2026 at 09:18:03AM +0100, Johannes Thumshirn wrote:
> Hi these are known problems and Dongjiang Zhu and me have sent patches
> for this as well. Can you try Dongjiang's series at:
> https://lore.kernel.org/linux-btrfs/cover.1795600611.git.zhudongjiang@fygo.io/

Hi Johannes,

Thanks for pointing me to Dongjiang's v4 series! I applied all 4 patches
on top of v7.4-rc6 (9d6d8bdd5ad5) and tested them:

- QEMU/KVM: the minimal reproducer script from this report passed
  cleanly (12 rounds without -EAGAIN / forced read-only) with no dmesg
  errors or warnings.
- Production NAS: booted the patched kernel on the NAS with three 14TB
  HGST HC620 HM-SMR drives (including the previously affected drive).
  All zoned filesystems mounted rw and are running normally under
  ongoing writes, with active zones well below the device limit and no
  Btrfs errors in dmesg.

Many thanks to Dongjiang Zhu (CC'd) for the patches, and thank you for
the quick response! I will keep running this kernel on the NAS and
report back if any issue shows up.

Tested-by: W A <waautomata@gmail.com>

Best regards,
W A
