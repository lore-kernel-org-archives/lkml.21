Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135284;
	b=GBfMPK23nyRv+iNiCRnSfXdm/GFdEAy7PI457hpkdd9Uce194dURMd8J0P3GMeBa2W5z
	 aKiXcaJwcdKXffWPXxbxrrt4H1S/vHUM573pIYVzukVqqznyQ+tEZTXt2Pz5rKKDwVcOs
	 kSd6svrfLyZ1i9pl7if6yOTxuiwkezb3fIrLhYALjvs35LjoLZddl1XmlPeUJ4SpOEtzi
	 cn0z43wrwpiOK1nufFR6eUCoKYYvI2BEZQY0/QcNEiz7Y4zxEXjKTgPkp/l8r/PDxc1+4
	 +Vjar4lJH8+LyFHCEZv/qV2lj4DyJX70DC9xvENfWBp31VXGTZY72m8UW+IHw1s6cPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=;
	b=vtUXlPNydtmslgj0KHx58eYICwXICwt8pMhc8mvsvPlOIMb5VoHhZ1c5YfKv3+iwHB1y
	 belRPdOUrzCosr1LRQosNVSp5RyCFA70Zod8A2hvY5ZKS26RA38r4WwXH3tXnHGCfSzYo
	 2OJjSqqLxY2n+fXzmZaq8q3Jno1NFdkxEPJpj0BA4kELE0wU2KunUG3lz4e/OTApk2Hpo
	 +Ms0CAC75S1dwC7P6ICqQLUmRPQ8ffTRqHxi2/AOkpOqiRFg3R4/cSfElAgcql57ZaqEg
	 68W2Il/jJgvv+9T7Titb7RVA+F8McTL7ct6eTji6vRFH64uPmHNFEtyrWcLVMfp8HtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgki64UA;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596AC606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596AC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgki64UA
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso745373a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 20:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797135283; x=1797740083; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=;
        b=lgki64UAyjaSzFnpo/N683Jk1aJqSdcWT0H9O5nEon/Nsl6hz+gruZyf/+wUYoE7JP
         ondOXWXbR6cu09sOFtHMEwd/1XsnuMgBzrK83bLuV/z8uaT4bZWtjX6aaRAX5hP9UmkK
         wcLtlbN7a9YoSUmzcyg1U13+CxNqOcBXfF5ALSklR4NAbkIAFUHmC3ThJUmmfYly24UJ
         UQqqQJaQC2Vxyx/AlcptKbKntvpMf9dkz8OuipxO7eb4lVNbjpXWl73xHIVUcP/7HQoa
         Yv6SnclAR0swHbUspSZVB36aOuTF5d+NXwnwFGWaSgDw+wtDFrQM2+06QYBDj/O/wzlG
         eppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135283; x=1797740083;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SCuibw0SIQE5KrEKGfsTzUwB8KYjnY2sjW4q6whx8N4=;
        b=2xBDRP3EyDy37wtCeIpW3X17+9N7JRExkPpZfBdPb7r/QDbtUvcZzazdKWxIGhaTjR
         MohTZ5UkqmfQRyF40S6rp7iPq9NVxSv4UqWfJ3qQrcM0yl5uuuLdMWN6oQ0NrlAgT7N9
         fX1onR0gIVShHfBUDv92ZVccGJCrilkZJ6jrSIvpQPv0vfqrE6LP4gY+Klx8iKY3RpJW
         LPKHiBs7PteN/eHu/Z1t6aiuGGWA7eGeOTzWy3HzIhiMsor9s+ntsxluzNUA4lmWd2H4
         YVsd8GBYlQ0XuglGr68CkxXoUFWbU6qehny4hHlZZVne30UNHcs+4ckbD2MNdpJ3n/Ob
         YjHA==
X-Forwarded-Encrypted: i=1; AL+hErEfZZa10TvfSoQ/yq8rZ6u18Mi0u+iZ6c4W0OlZWX/dfZfaLFafRDFeP+bdBHB2SrqmriL4kOmq3XVm/yE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1rzoV1LlUhKsXis5iT6S9eqyv2Ac0rJ0WJlcgUNTOr3lvH2iG
	6sGVOh1Re7uft2gablOPW9j2CLtYHCRVk6dG7O5GhdmVLyO0m2x7nEak53ZpwQySTbM=
X-Gm-Gg: AZFdTZdv0JE/CE4O6QIGi8HtSKtFTTM4uox2s8tPEB3j6/IGDiTr/YXOTy+ejW1hUW4
	XbIwIbq30Zl0Bb+VNPpKZ6evjyNm3B3LhjmHhQL++vbJI+BnS6Tac9r8+qLYi4k15i7r84x1I0V
	1R5e0MRYCpyOUf6313sZ6yHAZOUCKqq+tH43VB1MpoD/iqRPeIoFC/VuRsnP/i7L4q+mB0OOXcy
	EmV2P8IS9vJf2LyHZcwUwY7Jgx8xf5BiSY9/5198XAy9T6jRimWBJm111jywJNB2mUWGncMCgjA
	bMzsQLEiOEDzTc0+++NRqdV0P0oLhBO/aiIRH8FaGLGkWZT0soK+jEIyvuT1EOQWCdYtifbPrsR
	32STrtWY97S0FspVcl1pyT3wM5NBwUk9mdphcVlD/oshEcZDL2aNsVeriqrzsPmB9wbLJv2vxHW
	M3xuEKb2X1+SCnFtscIt1QioHFq9XxnvGH4xJLas4G3IYegg53pt+lsue5sgzio/rMPAZND92Sq
	6VGjqUZvATA+XSIWH5woPXl/jOSxodo4NNOQ13YGU/KtxQ3sTrvpzZ88RNC4UpDRn+IDjkXrVOF
X-Received: by 2002:a17:90b:3ece:b0:3ac:af8b:6f3 with SMTP id 98e67ed59e1d1-3b8e0714c2fmr2315537a91.52.1797135283552;
        Sat, 12 Dec 2026 20:14:43 -0800 (PST)
Received: from [127.0.1.1] ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf53dba0sm10416813a91.16.2026.12.12.20.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:14:43 -0800 (PST)
Message-ID: <6b1e1bb3.df65e2c5.2c4b73.cd7f@mx.google.com>
Date: Sat, 12 Dec 2026 20:14:43 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [f2fs-dev] [PATCH v2 1/2] f2fs: return an error when the entry to
 unlink is not found
In-Reply-To: <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
References: <20261211124813.719943-2-yifeichu24@gmail.com>
 <b03b9169-5768-4d06-bd0b-d20e61493fe6@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Chao,

Thanks for the review, and sorry for the slow turn-around.

On 1/2 ("return an error when the entry to unlink is not found"): you are
right.  The entry is the one f2fs_symlink() has just added with
f2fs_add_link(), using the same dentry->d_name, so __do_unlink() should
always find it.  A miss would mean the directory block could not be read
back or the directory is corrupted, which is not a normal path.  I have
dropped that patch.

On 2/2 ("don't hide a failed symlink rollback"): I rebased onto the dev
branch.  The rollback is already restructured there -- f2fs_symlink()
calls __do_unlink() from the unlink_free_inode label, checks the return
value, and keeps the broken symlink on failure:

	unlink_free_inode:
		ret = __do_unlink(dir, inode, &dentry->d_name);
		if (ret) {
			/* Give up and leave a broken symlink. */
			d_instantiate_new(dentry, inode);
			goto out;
		}

So the d_drop() part of my patch does not apply, and I am not trying to
change the "leave a broken symlink" behaviour -- it looks deliberate and
keeps the dentry consistent.

The only thing I still see is that the failure is silent: the branch logs
nothing, so a rollback that fails with -EIO (cp_error) or -ENOSPC (no
orphan inode slot) leaves no trace.  The rebased version is therefore a
single patch that only adds an f2fs_warn() with the error there, no
behaviour change.  I have just sent it as [PATCH v3] in this thread.

If you think even the warning is not worth it, I will drop the series
entirely -- I would rather not add churn for a log line.

Thanks,
Yifei
