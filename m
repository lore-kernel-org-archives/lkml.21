Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801248;
	b=a9+jldSBEOG0uQGjH4EnfzekgS4xz6OffxXc8ek04ZjaEYzfmdPECPFY1hneJgPGu5xF
	 7xiZGQoIVmCcBrXWOK/zPcw0KzDXMU+cjRcJVZ/QpaoE/lvyjOitvyZVUqoU3O915ERhv
	 kBx9VyuHkJWH27+WEwtaftWF/qcESR6zFo9HFSO8g4LSPUmhrngXCZGAa26SGi9O+6zQ3
	 0KgMkBsXYYNc1pnwyp35TdMPDteEQXwehmqsMCG5g+wyVgk1HIp7fZMHconvMBaBoPWJk
	 ecGUTsPHYgjsLm1ie1KVMa+L06dfKu6UL5oqMVClu7q2K0hVEoHeKNr5TTWJKTR8miA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
	b=tMMXkntzEAxdzlfzv+KQkEDQ1r6KKM1Lft/FWKlXZWd/u2ySVonSViRcS8UIX0oorZ8c
	 cNwrFmbndRTrO1B/zcOD1NSi51Ct8mQf7Z5zCXaooMJjtBZ/Iiyj1zCPQo9iNy2mVFY/b
	 0pcHGi4Z7UPMLJkL0jHflarPPhNNw/yt36/mSix2ZD9qqNn1QJXrHYxmAt9ClnMttHkFi
	 tSx+BJkEGacOCWnXaK3oG+wJqvEHUwopkZKq8k+2nt9HDZrQIYqGZ/SYTWIkXYUdp6Cn5
	 jPdr02/Tq895Z7QUj4WBACZmM5RgIsQVpKDfaJczu19RL+GY0jhHyRRpwz6Tkp++TEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaicGx3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0CF606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TaicGx3a
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-681d53ff8f8so1002076d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:14:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801247; cv=none;
        d=google.com; s=arc-20260327;
        b=VBbgEJKyQJLg5ZtXbtBarMgn3xiO+BFqwFroMFr0zCDtxPROBRVbgBJirtWF6zmpFa
         rdhAmRx7d/n43B1CXG8rxVzv9PPLZ8afgD/Fy849rWRM7jNbircdTbrLt7tcZYnKRum+
         epQkKg/7b4Mk6zCrZqm2JPRWd7gFd6sF38RPk+10ohqUE0tclLOwJwa2NKQYCfMmt4Ne
         msDeAFMtuVRd2kb5RVcYoOMpjWB9Hnfa/oJRabxbDxn5XTS2Dht9042V/P0XZ+C32Waj
         AiceZDTBYisYB/OwxnFSU7szojM8mp9g8VhkTOr1a/1pkl9BhK0gGdasjnnbxs1jqEvF
         ZqdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        fh=ycRf/ch/mbtmW6ah60n49soPmf/5XDrefmtDYgf5Z2Y=;
        b=eMHSZnGj4Pk0JbukGHYDkZlf3sJhCOEEBWKW9UzyQmYCw/d6qejDOkZDiwa9DtQ0c0
         Ggchc+4TnUxMwqQ8Z4uWqS/fXMFqWUyJU7DI7ZYFnrILGD1AcmyE6YOJP+5Q6Yzlc5iw
         C9kx9hW53aZy9Eohg0ySmHQFtQig5n/H5BHSDiW5hYP5fZZ4UzQTCwmywGN9XZs52uXr
         e02ft/xvWAhbSe5Hms3SJCi/+nLiHwNwc7GS6nrUlE46BdIS2JJ9HtTMs/WyIUJR+QI2
         C+8PgEkZfpNc8Wog6bnHkyxJv8ArGlYXYR0Av/6vBDSby0/Hn3S9/rpxYPkf3NpFFt77
         hWlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801247; x=1798406047; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        b=TaicGx3ak9VmKuByuGZyOjGH9UZTrrtjsnRw9fKqWQ0ZzZehkcT4wNEoPrqgHXGWEG
         Exb8dZK9+An0t5P2XCJvNFj9HTpch51aXE6vpFWVYHMyx03jKaav3xfxGQ7qRFc9Skq7
         XvDAdZFFkHSdiF8JD2bMT1WFHI5SfnRIbvEkp6QdQd8/AIZO9i7cyO+tUcoMJPnNGF8W
         AT2hEEFP5K/52WzG2xAeYJJ/yvx8aaono+4FtY1lH6yzvAlL+xUTJBLwY8IXa6f7T9BD
         CYcKcR7D/qXve6H5k8HWD/399WRvQk7JkB3TpS3NeBVHKcDRlkngLbQuiBDPGqVJb2my
         jmfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801247; x=1798406047;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BuV+YCyaMXrTA/ALayEvc/0u8kVUJajQuhi7LcpVZKQ=;
        b=xQ8oJ9EEFu8CxEq6Jg3sROcg5OP1Pjk0sMqM/JVmfpPNjEJYwBxrrwmPHzp85h9YQ1
         kYB9HuQ8VFSY4A6Vx2KtOYyAKztwfgVUU/ET45c4pmJUbt4rfQluTu/XjHraxkah/3C9
         7uZjMqRt6Mtts9w333eQnvaTzhHaoDAAR0d5dmmTJruKGuERsLToIWMOBv1Kmi3YOtXO
         4O3kpaifR+jNrppE0Plb9FO9wV4L3Od0N5x2rRnKXZ+IWe63yByMp5lA7DHFcasr6dsc
         eZ2h8qlXTnh6hCwKrWXYSOjV9BR4T+/s7sYOxp3UvyY3xSqiASfX/UjqErpJo0gdpL6p
         c0rw==
X-Forwarded-Encrypted: i=1; AL+hErGKFL4PZ5aSSaPvzz5Geb+xR422bylfKoIGc6+EDm6QKuwe/umBbl18LgmavaYYw0zxFcDsO6Llrrz+NN4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbYNZloYD2Dd8c6RRhCVH8xdUNBiaG6w4G2bjo7tpsh4IV0paL
	mG2myCWKg7YSB6VG1edmsHHPF9zjv7XlAFq/VsaLAn/82gkEvy+KFxzh7B1CqYz5fGkkofz0u8P
	Kg8eLuB3wfGOeQ+xNEOVsls48Vui8oG0=
X-Gm-Gg: AZFdTZfC9Vdf13HHDt+LX4QoHwGSdwNwRjn7B87Ey3eZ8kUWsA9rDG1J8i4mJB1urAO
	6qvSOcak1m5SRb3VEKKRaQ90jAFtkhzYO9IxtJE0I2YeP8huRLvY67DKE82LHwY1q+J9jaczLZC
	s968BoV1Wrhha9hXzinQNDxAlmwwmY9pS7CbB+mTy0+6UyrCJwJgsWIoijbyeuMvE7axOnJ81i/
	YWRI2mcuEbnpWZNJcwnBOk0HhqEjx+zF00MJq+U+LRnrf7YP3MspEzFoN54pmQ6Hs6YLMbqB1XT
	3hvjDGRdPgfT+I3JV3RNas/ePr0gZzC2ECjwC911IiDV8uxMi56o2ipZLqOOXy9gctODYy7qf6D
	FinCFtjg5p2xsfYCpSZxSu8XL7vGB4Vf5KHNrOWqBbAM9JlyMFo46DRpj1YQH3OMwaGhbODccL3
	C9yizW9JeRsvNky9rwomoEHsd4bFDdAHU=
X-Received: by 2002:a05:690e:d55:b0:680:c077:b7a with SMTP id
 956f58d0204a3-681da78b02dmr1073506d50.78.1797801247355; Sun, 20 Dec 2026
 13:14:07 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 22:14:06 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 22:14:06 +0100
X-Gm-Features: Aa3M54pD0cygZs4bK0Jq3OVvzKXo7v2oAEWMqqxB61mgihZ1mEznmUOe96IWI1Y
Message-ID: <CAJiLh+00izAuhjOGxSFOk6vHcwtO2f8XF65N0mn1M1yCTftJzw@mail.gmail.com>
Subject: ntfs3: infinite loop in ntfs_compress_write() sparse-run guard,
 reintroduced by delalloc support
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000b9eec906631738da"

--000000000000b9eec906631738da
Content-Type: text/plain; charset="UTF-8"

Hi Konstantin,

ntfs_compress_write() in fs/ntfs3/file.c can spin forever on a
compressed file whose sparse run does not advance i_valid. I checked
this directly against the current torvalds/linux tree, not against
any downstream report.

Current code (fs/ntfs3/file.c, around line 1048):

	if (lcn == SPARSE_LCN) {
		ni->i_valid = valid =
			frame_vbo + ((u64)clen << sbi->cluster_bits);
		continue;
	}

This loop (while (valid < pos)) only terminates if valid keeps
increasing. If attr_data_get_block() returns clen == 0 for a sparse
run at a frame-aligned offset, the computed valid equals frame_vbo,
which can equal the current valid, so the loop never progresses.

This guard was already fixed once: commit
27b75ca4e51e3e4554dc85dbf1a0246c66106fd3
("fs/ntfs3: prevent infinite loops caused by the next valid being the
same") added exactly this check:

	if (lcn == SPARSE_LCN) {
		valid = frame_vbo + ((u64)clen << sbi->cluster_bits);
		if (ni->i_valid == valid) {
			err = -EINVAL;
			goto out;
		}
		ni->i_valid = valid;
		continue;
	}

It was then dropped by commit 10d7c95af043b45a85dc738c3271bf760ff3577e
("fs/ntfs3: add delayed-allocation (delalloc) support"), which
replaced the guarded version with the unguarded one shown above. I
confirmed both commits and the current state with git blame and git
show against torvalds/linux directly; this is not secondhand.

I reproduced the hang with a small constructed NTFS image (64 MiB,
512-byte sector, 4 KiB cluster) containing a compressed file with a
sparse run at VCN 0 and a real cluster at VCN 1, then issuing
pwrite(fd, "A", 1, 0x2000) past valid_size. The write never returns;
a second writer on the same inode goes to D state in
ntfs_file_write_iter.

Suggested fix: restore the equality check before assigning i_valid,
the same way 27b75ca4e51e did:

	if (lcn == SPARSE_LCN) {
		valid = frame_vbo + ((u64)clen << sbi->cluster_bits);
		if (ni->i_valid == valid) {
			err = -EINVAL;
			goto out;
		}
		ni->i_valid = valid;
		continue;
	}

Fixes: 10d7c95af043 ("fs/ntfs3: add delayed-allocation (delalloc) support")

This is a kernel-side spin holding the inode lock, reachable from a
mounted, write-enabled, malicious or corrupted NTFS image; I have not
found any memory corruption alongside it, just the hang.

Thanks,
David Fisk

--000000000000b9eec906631738da
Content-Type: text/plain; charset="US-ASCII"; name="ntfs3-report-verified.txt"
Content-Disposition: attachment; filename="ntfs3-report-verified.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 42301313a0f9fbce_0.1

SGkgS29uc3RhbnRpbiwKCm50ZnNfY29tcHJlc3Nfd3JpdGUoKSBpbiBmcy9udGZzMy9maWxlLmMg
Y2FuIHNwaW4gZm9yZXZlciBvbiBhCmNvbXByZXNzZWQgZmlsZSB3aG9zZSBzcGFyc2UgcnVuIGRv
ZXMgbm90IGFkdmFuY2UgaV92YWxpZC4gSSBjaGVja2VkCnRoaXMgZGlyZWN0bHkgYWdhaW5zdCB0
aGUgY3VycmVudCB0b3J2YWxkcy9saW51eCB0cmVlLCBub3QgYWdhaW5zdAphbnkgZG93bnN0cmVh
bSByZXBvcnQuCgpDdXJyZW50IGNvZGUgKGZzL250ZnMzL2ZpbGUuYywgYXJvdW5kIGxpbmUgMTA0
OCk6CgoJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7CgkJbmktPmlfdmFsaWQgPSB2YWxpZCA9CgkJ
CWZyYW1lX3ZibyArICgodTY0KWNsZW4gPDwgc2JpLT5jbHVzdGVyX2JpdHMpOwoJCWNvbnRpbnVl
OwoJfQoKVGhpcyBsb29wICh3aGlsZSAodmFsaWQgPCBwb3MpKSBvbmx5IHRlcm1pbmF0ZXMgaWYg
dmFsaWQga2VlcHMKaW5jcmVhc2luZy4gSWYgYXR0cl9kYXRhX2dldF9ibG9jaygpIHJldHVybnMg
Y2xlbiA9PSAwIGZvciBhIHNwYXJzZQpydW4gYXQgYSBmcmFtZS1hbGlnbmVkIG9mZnNldCwgdGhl
IGNvbXB1dGVkIHZhbGlkIGVxdWFscyBmcmFtZV92Ym8sCndoaWNoIGNhbiBlcXVhbCB0aGUgY3Vy
cmVudCB2YWxpZCwgc28gdGhlIGxvb3AgbmV2ZXIgcHJvZ3Jlc3Nlcy4KClRoaXMgZ3VhcmQgd2Fz
IGFscmVhZHkgZml4ZWQgb25jZTogY29tbWl0IDI3Yjc1Y2E0ZTUxZTNlNDU1NGRjODVkYmYxYTAy
NDZjNjYxMDZmZDMKKCJmcy9udGZzMzogcHJldmVudCBpbmZpbml0ZSBsb29wcyBjYXVzZWQgYnkg
dGhlIG5leHQgdmFsaWQgYmVpbmcgdGhlCnNhbWUiKSBhZGRlZCBleGFjdGx5IHRoaXMgY2hlY2s6
CgoJaWYgKGxjbiA9PSBTUEFSU0VfTENOKSB7CgkJdmFsaWQgPSBmcmFtZV92Ym8gKyAoKHU2NClj
bGVuIDw8IHNiaS0+Y2x1c3Rlcl9iaXRzKTsKCQlpZiAobmktPmlfdmFsaWQgPT0gdmFsaWQpIHsK
CQkJZXJyID0gLUVJTlZBTDsKCQkJZ290byBvdXQ7CgkJfQoJCW5pLT5pX3ZhbGlkID0gdmFsaWQ7
CgkJY29udGludWU7Cgl9CgpJdCB3YXMgdGhlbiBkcm9wcGVkIGJ5IGNvbW1pdCAxMGQ3Yzk1YWYw
NDNiNDVhODVkYzczOGMzMjcxYmY3NjBmZjM1NzdlCigiZnMvbnRmczM6IGFkZCBkZWxheWVkLWFs
bG9jYXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IiksIHdoaWNoCnJlcGxhY2VkIHRoZSBndWFyZGVk
IHZlcnNpb24gd2l0aCB0aGUgdW5ndWFyZGVkIG9uZSBzaG93biBhYm92ZS4gSQpjb25maXJtZWQg
Ym90aCBjb21taXRzIGFuZCB0aGUgY3VycmVudCBzdGF0ZSB3aXRoIGdpdCBibGFtZSBhbmQgZ2l0
CnNob3cgYWdhaW5zdCB0b3J2YWxkcy9saW51eCBkaXJlY3RseTsgdGhpcyBpcyBub3Qgc2Vjb25k
aGFuZC4KCkkgcmVwcm9kdWNlZCB0aGUgaGFuZyB3aXRoIGEgc21hbGwgY29uc3RydWN0ZWQgTlRG
UyBpbWFnZSAoNjQgTWlCLAo1MTItYnl0ZSBzZWN0b3IsIDQgS2lCIGNsdXN0ZXIpIGNvbnRhaW5p
bmcgYSBjb21wcmVzc2VkIGZpbGUgd2l0aCBhCnNwYXJzZSBydW4gYXQgVkNOIDAgYW5kIGEgcmVh
bCBjbHVzdGVyIGF0IFZDTiAxLCB0aGVuIGlzc3VpbmcKcHdyaXRlKGZkLCAiQSIsIDEsIDB4MjAw
MCkgcGFzdCB2YWxpZF9zaXplLiBUaGUgd3JpdGUgbmV2ZXIgcmV0dXJuczsKYSBzZWNvbmQgd3Jp
dGVyIG9uIHRoZSBzYW1lIGlub2RlIGdvZXMgdG8gRCBzdGF0ZSBpbgpudGZzX2ZpbGVfd3JpdGVf
aXRlci4KClN1Z2dlc3RlZCBmaXg6IHJlc3RvcmUgdGhlIGVxdWFsaXR5IGNoZWNrIGJlZm9yZSBh
c3NpZ25pbmcgaV92YWxpZCwKdGhlIHNhbWUgd2F5IDI3Yjc1Y2E0ZTUxZSBkaWQ6CgoJaWYgKGxj
biA9PSBTUEFSU0VfTENOKSB7CgkJdmFsaWQgPSBmcmFtZV92Ym8gKyAoKHU2NCljbGVuIDw8IHNi
aS0+Y2x1c3Rlcl9iaXRzKTsKCQlpZiAobmktPmlfdmFsaWQgPT0gdmFsaWQpIHsKCQkJZXJyID0g
LUVJTlZBTDsKCQkJZ290byBvdXQ7CgkJfQoJCW5pLT5pX3ZhbGlkID0gdmFsaWQ7CgkJY29udGlu
dWU7Cgl9CgpGaXhlczogMTBkN2M5NWFmMDQzICgiZnMvbnRmczM6IGFkZCBkZWxheWVkLWFsbG9j
YXRpb24gKGRlbGFsbG9jKSBzdXBwb3J0IikKClRoaXMgaXMgYSBrZXJuZWwtc2lkZSBzcGluIGhv
bGRpbmcgdGhlIGlub2RlIGxvY2ssIHJlYWNoYWJsZSBmcm9tIGEKbW91bnRlZCwgd3JpdGUtZW5h
YmxlZCwgbWFsaWNpb3VzIG9yIGNvcnJ1cHRlZCBOVEZTIGltYWdlOyBJIGhhdmUgbm90CmZvdW5k
IGFueSBtZW1vcnkgY29ycnVwdGlvbiBhbG9uZ3NpZGUgaXQsIGp1c3QgdGhlIGhhbmcuCgpUaGFu
a3MsCkRhdmlkIEZpc2sK
--000000000000b9eec906631738da--
