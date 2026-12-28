Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498617;
	b=MlD+QjIggUwZ5cboON863HlU3ajm3vvPhIgufCubcdoMoBE/a2n20ANOSFnedZxt0pNu
	 SAj/lIUVocGuQeIPWdAXe/DF15DK76GfrMJAnyZqFh8Q7Rr6APjTXRbA2d/XxIF2b1aor
	 JVpSJOqQua3PdCsVXKSQFjG2SrVfYy9izcxxS3IxTcSBvySUiOdIi+/0yTHtG8JXaq0Hd
	 eyfiYBt4bJSa1C1R/kIqkcVUR2sS9uBPEO4plAhX5M/5+xk6i5ApG4ITrqoln1NkKchOH
	 mkc/F9N6jpTyo2BEJB90dFJaOVsOUEM/h5uWZTjv6Z/oKyc48xslbZt2pLc8DfDLoog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
	b=3MOcb7mz7YO+pb29GJXo6SgdUGuxr5Gylja2hyr9VXOZskoL9J9WjQmjeXnpwbFHk3zJ
	 a56EcY8CoVylh0Ge5m/ROlEKfVHYzVVboQ4pH8+Q+hN4sZ1bo8htnb2dYr3Fg1oINXgP1
	 0jb+L2zOMCQxbHkSBx3qbku0r760E52wELdDYBy1Y/CKroW1tb0GKEHve0DOca+ReqROX
	 RIWzIJMG3jUBgHLlxd9YL61P9wmMM07Vr2b/B3932mbYZZyVhr7AliSEamxTdqIPJl4/o
	 OxrX15vdwgxtpEfCw6aw+s9Q5iFLqGXtS9DyeZmcKf7hnwJiJTAhw+xqFb8/SJrwGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE73E606A686
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE73E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYmPvZ1n
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f037541aefso1686908e0c.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:56:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498616; x=1799103416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=XYmPvZ1nU/q600R+ESgz35baM5dvXYjaSNTVdapC41wL9r0c/pMYscUhnXDZUE5X77
         Y9zmguvv3hREy9pkGBePZlzi/WPaFUxemVWiH1VZU9uUAkNsEjER0QOBxnmHGvYbRAqZ
         0cI0E4Je/hbh+FgsPFxcs5UmrSX7fpMFlhHf12r1qQ6gQRd+vd2aiudjFPC3AlgcR65c
         zZgg67ERZuPPhL3qpdkKGU5x1qrCzmqsq9o1XmtWPXEj+R2C5NQru8hTAhJV1EngGf5T
         zxA/nYRi0wbdz37qveGs//1kq54Wug6ZIQ11X/j3iL09KwRKP9CXjd0hQR+U57wjHHJ0
         desQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498616; x=1799103416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZ3qsDhxsB19rKF59RttisFJqZ4RVTflG0OSa2LRxCA=;
        b=b1uokN4HM1auEH9cboAkR0ZV5tHhJTCRP33QKvobUNcXs+UB+1vs/tUydUG7PkH/BF
         CiPAoqcfHfLEk1DRtKHlFGiButiUlaptHbmaUyAz1etd/nlfpO8AxfFfIEGeCKg6dsjW
         an2FrhTD04UJma7X1QzMrJVz5eowkqvl4/rp/+fZsK3IYwRW60Y+WHf8QufJDTxYjB7D
         AUtYS/CQ5qedWX/PrXTxodJXsJdFCYy1BKrAJy9hVIJEM95uCHGPZX5v4L+BK8IWlY48
         YAG4iVIVJe2seX/nI9fxsjGvRtQ8EUIcsEglatqJ2oB2i0C61odw4wneYtfQjt647+U/
         nJWQ==
X-Forwarded-Encrypted: i=1; AL+hErECOiwgo7IXPqak/YaLAmidbfxyJzqmvmN+2ba6FchVUUw7+yTZ3zqjtTm838go+MvD/Bcfg+iwKX32L/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9RkZck7VyzQXp9EM0BTvvKY83nLAJx6N5qDmXXQqFUq+memvJ
	ZNY7lxUicE48b8uid5et4PmI9r3ybXO7YWvBPwBnU0K8vPEPC7WmF0br
X-Gm-Gg: AZFdTZc8Q0aR/YHv1TzoGBddF00/o9ZKWc42B3l2BIg88S9H1ORRpT8i+fSToomup4o
	BozfyuzQWXlsRR9jZH7FWXkrDdoh5sNIBU57+gPNei8tbzbyyUDsZcPVjjnG+keuYW1t3nBLAKp
	xhGTx4g6TSqxktEx3fHjKUHwr1RF/KWOZ+o/5ln1goDVDCAALwxHpPsT8GfmVv+5gBJjYxZvUgU
	2n5fyv53o5Xfi+VTimM9Sjpu0DivOOmYNYKl11rM1KM6onPFwjn1bZT7gMyhxRm9dAYI2SAx34Q
	ggOMCPeSHoZiqeuZ939HysktOxN8oAEDyjSM8DnveBkCnC8aNArgvzhEmJHb1t+UKuyHiMJbY7U
	QtAtFhQI3te3IBvDnqcx5Gs3gdy7aFpdCeaQFCT40WrqCBreKPL7ODor5d38f6LPaB3FUFAFZCD
	nB6lpX1Yb9oADR4FZ+bJeNyVhZqDkiZO+Co/lqX94/SbJ4O81onw0Dep1isu9r8gFRao2D7z9MW
	VMn7SoD1CVy8w4vkUMaorGzg78vbGU3JRq5zE8fnB00tHXXhI6wM1/OjX0Ppt2ADse6l1lh8qv9
	JlhyDkupMG8cRu7JYQYA+UAR0bAqtRYhTlfmbXy5y2iu+l1jwhwONejsUk6pY/1bXmR5EHCd1EY
	EUzgoG8Szuf6db03EurCQ/VzUrj72rMdKKOp3IR5sr1xttHzrE5ewHkcW1w4jx7PHFmXk5cPGIw
	==
X-Received: by 2002:a05:6122:e225:b0:5f0:42e1:d0b3 with SMTP id 71dfb90a1353d-5f1f4b88ad3mr5645189e0c.11.1798498615695;
        Mon, 28 Dec 2026 14:56:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f20cbb2595sm3457408e0c.3.2026.12.28.14.56.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:56:54 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 14:56:50 -0800
Message-Id: <DNWQJRNPT0CT.2QEBDYQEBAQBV@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Henry Qiu" <linux@cbcicada.com>, <linux-integrity@vger.kernel.org>
Cc: "Mimi Zohar" <zohar@linux.ibm.com>, "Roberto Sassu"
 <roberto.sassu@huawei.com>, "Dmitry Kasatkin" <dmitry.kasatkin@gmail.com>,
 "Eric Snowberg" <eric.snowberg@oracle.com>, "Paul Moore"
 <paul@paul-moore.com>, "James Morris" <jmorris@namei.org>, "Serge E.
 Hallyn" <serge@hallyn.com>, <linux-kernel@vger.kernel.org>,
 <linux-security-module@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [RFC PATCH] ima: measure BPF program load attempts as critical
 data
In-Reply-To: <20261228084816.60894-1-linux@cbcicada.com>
References: <20261228084816.60894-1-linux@cbcicada.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 12:48 AM Henry Qiu <linux@cbcicada.com> wrote:
> bpf_prog_calc_tag() already clears map FDs when computing the program
> tag. IMA applies the same principle when measuring instructions: it
> hashes a copy with direct map FDs set to zero. For BTF references, zero

Nack.
LSMs should not parse bpf insns or keep their own copy of
bpf_prog_calc_tag(). That's a layering violation.

> When the hook runs, IMA records the event as "bpf_load" if the policy
> selects it for measurement. Since BPF events are critical data, the rule
> "measure func=CRITICAL_DATA" covers them, as does the
> ima_policy=critical_data boot option. To select only BPF events, use

sashiko is right about the cost.
It hits hosts that didn't ask to measure bpf.

With ima_policy=critical_data a container with a bpf token can now
OOM the host. Every load with a new prog name adds a record, even when
the verifier rejects the prog. IMA keeps the record and doesn't charge
it to memcg.

With ima_policy=tcb IMA copies and hashes the insns on every load.
Then it finds no rule for bpf and drops the digest.

> To generate a reference value for the insn_digest field shown above, use
> the instruction array the loader is about to submit via the bpf()
> syscall with the BPF_PROG_LOAD command, after any relocations.

This digest doesn't identify the prog.
libbpf patches CO-RE offsets and kfunc ids into the insns,
so the same prog has a different digest on another kernel.

Different progs can have the same digest too.
Take an unsigned xdp prog and add one BPF_CORE_TYPE_ID_LOCAL relo:

  bpf_check()
    security_bpf_prog_load()   r0 = XDP_DROP; exit   <- IMA hashes this
    bpf_check_core_relo()      r0 = XDP_PASS; exit   <- this runs

libbpf loads progs that share a subprog as entries.
Every entry gets a record with the digest of one insn:

  bpf_prog_alloc_entries()
    eattr.insn_cnt = 1;
    entry = bpf_prog_alloc_attr(&eattr, uattr);
    security_bpf_prog_load(entry, ...);      <- entry->len == 1

> A future BPF change could expose their digest so that measurements could
> distinguish programs with identical instructions but different signed
> map data.

No need. A light skeleton embeds the loader insns, the map data and
the signature in the binary.
IMA can measure that binary and the signing keys today:

  measure func=BPRM_CHECK
  measure func=KEY_CHECK keyrings=.bpf

Use these rules instead, and let bpf-lsm reject unsigned loads.
See Documentation/bpf/signing.rst.

pw-bot: cr
