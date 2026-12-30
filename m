Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621900;
	b=2qCFhM5tWZYZ2Gc0VW6IldnqtZn6RlRGMLDZf3Ui8Vcp6MaZvSzUp3oy57EvIIobkt4R
	 IGLoejptk3rBtMXy8AjIXXAIUfh0YColGKvEp7uYric62OW9QELrExbnHge+wRxl7MhJ3
	 c2G5C0RNUYJyjzTJYlWVecHVYVgEprYrm5aLWXaYN3D5DFS8CFPWFF2gfZTFPN+cueENs
	 tXHUxzlKM8i8ygrmvXNrWukh2T2dTJjXGRhz1kZsiX4sPWPT5CjNLNbW6dH1dwHl66tL+
	 mZe2Dy5tDWrYUrF4X8WlI79kZrm5cf5c8BPAVrseuW9sbRcPRcsejTyWsMFoCp03CjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
	b=XXfeFn0/AS/KWEF+uGwaR53cPnOJ0GrDVAaK8zrJ/T59oRN2P07R8jpS8ZThvKBFCWQx
	 c48hXE5v4lPINJPYX2WGondK5tfW9++MM6x95d5HboA9i+nEDhr3iQMlHYrFHakG9ohWs
	 HR8vZgjHJlmFLQ9ou9ZMBwa1qak+zuXf/qBnRdqdRHAMe6idmIPKjE9VdyyeNFd2fNzlv
	 PhKoZdrqkX9lBi4E2tH3h52pwRZE7l6lASsf/re5N6jqVF1WLRzolHe+E4IKeCwzNFHvB
	 8N+VPqzmHOl/Zb2Eh17Iks/3KNrZA1hbPaszkukpytFUbQ73gVzyR5gy3FBZ7k6iBaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4E1606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MNmzh1wC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso49347575e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798621898; x=1799226698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=MNmzh1wCfOV2mXFUeyzPhCc9LEQqQLdYrdr4M1darhw8LPEHKvhtgbtQCrsbukWKQE
         3MeKmOpikIVAGZItHU8y66DlHeTYuryhNemnKVAGlMOD4AS4v3Yg92aMeUP6KiJDh76o
         135/a6IarF2T7BNHE0T5YM34qjM32suIx6GGis6mHBJX9/mUOF8U0cxXzY2xbOit4onu
         4k7OFXMmtDRcxWxAQL3zg4b6VvrfyodlUZa9hwqestYrJjLzikzT70UeUU6Jhxban4U4
         8VdbUqj/lU+bz+f0GLoeipHxcb01qEkIBbsYKAzg+f4iNj41ep+eYmgnNTkd6ScXtqw1
         Owag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621898; x=1799226698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHvPkeNb33w9QC4tCuUsHyLVmmkkUCG7ESK2fwnpMmw=;
        b=SSXGpNO3VuFy55OgZzzENpXdPHTTjhad66oEyPN/5+ouR0VQGPGpGIJC7afteWVzjq
         CfaS88CHelyw83Ec/2u+1mFikV8F2EkGIA9bbK4D0X5FePXJzJ4VST2mhhGR8tLDpMdc
         6FVEEo+ulB2/+m294I76csiUX1iDHfQm7Amt+tcgkDmk7DPAh4FW/H7NbWxFjV9Rm0IA
         Nnvs20ZWJ71TFiZp6BhGtP0qPRzdQnYKEw61P4letFvp2V5Tiu3rLQoTZXbXFzGwe7Nz
         zClsLYFVzVGhe2CEvqAt+8L6tyqoNmySfv6vx++p/wv++MAZ2vRutHRKNutYnOxFCoE6
         RYlA==
X-Forwarded-Encrypted: i=1; AL+hErGw4dUC1s7BINFKw1IvE0tl9i61kxiFm7GlQcq0La8/8uNhnDEDbIhSym5WHZzgRiFPpBhbY8IdGf6vE5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEd74L9ituy9eHu67V8c0PVSJxiDsbSXceaaggT8w/TUte0Cmv
	N3EWx7NIOrYlfcAPiYLl4lq4tFJgPGiL6LJjbd9a0dKwF/odMmQ6VXCy5cgsXf2zrSk=
X-Gm-Gg: AZFdTZfC+hhjgS9/PUPIaGBT0VotYdZ4su+53yT/77qRYLKA+1TMnjWS2vIj+x2QjGp
	SSsnEK7uZEShb0/0BfWp1eACmzg1/biz0Qe+Z7nOnVvG+pSaNJqytVZAXc+pwyEDPrN5EWKsEnQ
	i6pyWku+9lduOFkFGVa6sG3vI4oC5irly6Mqlm97DvkoDaMcEHRbnwB9peSPNsxiulx4qttQ3ze
	oLWvQ8XibBNqOcDaKazaf13hsxS3He/w1nQ4VlMuoxaNHDJXYlfeMRxi+oaMO3dQl1j+wdgATUn
	q+TbbUqdyynLAhMO1DD2Z/t9GIqmIaNaFU1K0LPtHQPf7uW2uPGpoMuQ3tIRGThRmKc5UFEujpb
	siTp8YiDNXQFsRE8Cp7K3UmenHCaU/V/xYwfU47mAB6hJFxy//jm5w072b/zBq8M3H5UWjcvXD3
	ofztRv+ZpWgymfVDJl0H9xbKPOEHIUUmv8/C8HMZB32nDFuFylAPJZmM+xrvj3bUt3Dpu/kLd+/
	nJMcmTN8Kd2wllHSR1t38wbp6UlF4oGlDk+mNCnzLMNIKnKq2CBFwJ2+y3DKAhQKZ3g6ZAvKLQ3
	u5G4RSrIWEbj1mKjsmAFAk4nrjDzqb6TPvqRe8GQrBuHuwhzADDfeZjqaQsfZdxQGx8D6oIz5Na
	ATZj4G5eNwcgukWY1Qwx47ukm7GzWPwFpFtXjsAdMDvaSsZdlVAqA
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr350524315e9.4.1798621897882;
        Wed, 30 Dec 2026 01:11:37 -0800 (PST)
Received: from [192.168.1.5] ([223.64.40.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm36162127a91.6.2026.12.30.01.11.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:11:36 -0800 (PST)
Message-ID: <62f4ec6a-af36-4b75-9080-cdd102f97b65@clyso.com>
Date: Wed, 30 Dec 2026 10:09:17 +0100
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
Subject: Re: [PATCH] ceph: don't treat every LSM as one that uses security
 xattrs
To: Paul Moore <paul@paul-moore.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
 Viacheslav Dubeyko <slava@dubeyko.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 ceph-devel@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-kernel@vger.kernel.org, Zhipeng Li <qiuxinyidian@gmail.com>
References: <20261230-ceph-security-xattr-wanted-v1-1-f121a04a4e47@clyso.com>
 <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <CAHC9VhRv5pAdNWCh2jk4jQozA8tWWyUW5K6ea_MEvKCRR8HMPQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Paul,

 > Aside from the fact that there are other LSMs beyond SELinux and Smack
 > that rely on xattrs, we try very hard to abstract away individual LSM
 > details in the LSM framework, and I'm not sure this is a case where we
 > want to add an exception.  I'd much rather see us add a LSM API to ask
 > the framework if there are any LSMs that are enabled which use xattrs,
 > something like the following:
 >
 >  bool security_inode_xattrs_used(void)
 >  {
 >    return (blob_sizes.lbs_xattr_count > 0);
 >  }

Agreed, ceph should not know the names of LSMs. I'll move this into the
LSM framework in v2.

I don't think lbs_xattr_count is the right thing to test, though. It
counts the xattrs that LSMs may add when an inode is created, and EVM and
the BPF LSM set it too. EVM is LSM_ORDER_LAST, so with CONFIG_EVM=y it is
set whatever "lsm=" says. Booting a 7.4-rc2 based kernel that has
CONFIG_EVM=y with lsm.debug gives:

   lsm=            blob(xattr) count
   capability      1
   landlock        1
   bpf             9
   selinux         9

So the helper would always return true on such a kernel, and "ls -l"
would stay as slow as it is now.

What ceph needs to know is narrower: does an enabled LSM read an xattr of
the inode in d_instantiate()? Ceph calls d_splice_alias() while it handles
an MDS reply, and a getxattr that has to ask the MDS from there deadlocks.
LSMs that read xattrs at other times are not a problem.

In the tree only SELinux and Smack do that. EVM has no d_instantiate hook.
The BPF LSM registers every hook, so looking for a registered hook would
not work either, but its d_instantiate hook is not sleepable and
bpf_get_dentry_xattr() is KF_SLEEPABLE, so a BPF program can't read an
xattr there.

Would a flag that the LSM sets itself be OK for you? For example:

   /* the LSM reads inode xattrs in its d_instantiate hook */
   #define LSM_FLAG_INSTANTIATE_XATTR	BIT(2)

set in DEFINE_LSM() of SELinux and Smack, collected from the enabled LSMs
at boot, and

   bool security_d_instantiate_xattr(void);

for the filesystems. I'm open to other names, or to another place for the
flag.

Thanks,
Xiubo
