Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526819;
	b=oqfqXAJeRz9TOaLXFez4M9ZII5edXbutEw6xKi1V+k+uhs2WXf/A3f9/QHU5L1efx6Jj
	 QU/XWcljUzqHnD5aycMWPXl9wT+mmhKV3kXDeDAeIopN3uF3xi1J4YUJmhg5MmbQCDdlc
	 0MkCbc1LOBNI3YbHv0enzI5qk5nMhedDpK1dVrktwp6HpuH77wjQTR5lDBVsJ8vv/wf0M
	 aZmnv8eNsoUzJBai62Nzr9AIuh5HAT8pagWkwyVixExDAgt0vKv0XVEZnz4zezl7K0KyH
	 +dTGhK321N75rR+XwkFgn1ju8l2xHtju92momOYodu9qxR1bQBxyQsCXETaHX2IUPUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
	b=dmrmaorCa2wQl2nb22WcHe4paaz6nelsYK2nKtix/BixnHJs/pjctH3ldjzLQF9Gsh5P
	 btA5zD3rKAw6hF3hKsIm0H54MYGdywEzZuO6derW5UXb+JwfjCXJRBr7l1MfXQpv+EmzH
	 SPPq7blvIMrJbhbS/RHAw7r7+Tja5fKTQicft3IH5nhHFJq/L5OzmPF/jKPS+SKNoA8E7
	 EWtkiwyG2yqNbd/yopPDCKWuPYNAXGEtxT+xQ2EBXCpfEy5Ypj6N8oSx11GAEY8ljRlam
	 cReV9yFaJJXWDMG1XqT/aOrFtJJfEz2Y4snWLaLhxF4oY39m5B3GehuIlw8B2Ac9x3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="DoW1/ltH";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78057606AFD4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78057606AFD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DoW1/ltH
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so574308f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526818; x=1798131618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=DoW1/ltHFgEwG3RUOJlQ0pHzAu6hTvEg6P9AUD6MAmwotE3LTRjlIdLAqZYv65CQfN
         SMKlapblIqCnSNx2Hp7F2lZsmUeWbfqRy5lOz7gnjZPKi6qd1fdAIaVWKP64qXWx94P/
         KkG0Sv5NUBk9Z7/XdIUJgnIDXog6DgsIhLckpIpGqkW52azSQQL1kh55iVvBYSXNo42k
         O5WlYgISDssAiYSc4zvkyKk6/g79GlqkxobVDMdm7grWZZYVPrqV28qNOOEExyz2j/lV
         O6A1VNmmYO3aMwPzelAQtnkAyCQQD7fJZtd+fLSjzo0+lthEVL9cv8uL2BBFD47UdhI9
         4vcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526818; x=1798131618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=83Ya3sha5UIKnEqpXrqeqfOerycQwwdw75H9GYUj8v0=;
        b=U/H3uXWavn+uhhq5rgNIyEDwBn/3PPBLkpirEDg8SCxz/hIPR58ZsrKejkJj2ATLuq
         te0y2AoD2YEuu/xivLsp2IJo21VAPIrKJh6NaC4XYqJNZ/L8XUZWX8KVSyzceDCLR7xY
         l/TBdVzgs+Wmo0xJVROH0POqNpfabkgkGddCOeLrU4NyxASJLZyO1XdCIwuQGyThNn7X
         cM83tBzGXmYa/5LeB3kw/PqpAzTWY5g3kmoPoR5Ny1cofwc/9ZBvdQCed9v7J7xbs1qL
         gkOOk+rk/L0p16+aulGdz2TmckEt4R8Als/jNHPk1ctb3kX3DZVVDWy57m9zTLt1vi29
         bYNQ==
X-Forwarded-Encrypted: i=1; AL+hErHTUGfKCp6c1fAJtWyczA9W//woggQMgj8z+JsjbjOkWeERxb33NW12CYzjGs1RidKIUL7Mz2S6AuPo/i0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzfB4ZEFDAW49R2MeD4AH+3XrGJWWvcPhSuM6Jnf8YFiZKaMfm
	QZo9nQUBbRbxGv6vGMI75JY2uptgpFwXTwvrKvvJA8djX+9GDFxZzR402POkKzwnehI=
X-Gm-Gg: AZFdTZeIeoucklFL9d2sD/XfbrLdtiaU9XSLZWUtGvT8W6zo3Y9DFCLfCVFhU2Z5WZ9
	5nO2BhBGrN9O6aJpGwJ38TejaWvTuWlb3UvgQCJtBM0+8oXxEzOpakyAr/rR9KR4a5n0Wj7E9X9
	U2uKNYLympbKP3sAcr2ycbszRtXxO2BK6WVQBsK4MIRQSG35JzPIH8dbsvTCl27fdCIbbSQE3FK
	1EqC6+Y/XR4y53mGOfaAm9pGibfAZZLi1Ety2jRxD3Ryo4Unynd8MzDH72TioEqv/hjnd01TDa9
	17Z4SfX7dSTudsbZ464lOcdKkYKq/2bKIpdjQglU9m3xug70iPzLuwula6Dlbf7MeGoWJflegbY
	LW8+cfQenSa+0DTL1Ax1d0VYln3en7PFNkfMS8KzXjX6Us6x4Gnzb/cdDyMstgIphq5ndZ/legl
	86pFMMIk7kLrYSQfZadDP6qnV+aAyi2d5gIkn2R63hIkjdN5zgO6PzfNyvsoLRlCvUtWWvZtOA8
	MupKTAvMaEsdo30exMX7C4eAo1oGFApYHEJ8yQ1kLeto/bVMBVEBz6VNISuXypuMfS46narB6KE
	IWlfhmVPysC5ULxuv3jnhfI8mIjCC2OH1vwwSbOpaX/L/8lE5HEMUAl4gNEaFZOcEOQCFrE5T/0
	6YClPr466hg9NIs2DFAUYQUQB+QDMmzJUF9DcVI6FFkRduwOix5vM
X-Received: by 2002:a5d:5f49:0:b0:4ec:124c:4800 with SMTP id ffacd0b85a97d-4ec1b21a29dmr5126944f8f.8.1797526817656;
        Thu, 17 Dec 2026 09:00:17 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:16 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 17/43] ceph: don't wait for I_NEW inodes when removing session caps
Date: Thu, 17 Dec 2026 17:59:29 +0100
Message-ID: <20261217165956.2732454-18-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 7bd1af393a0e..ccc7ee162fab 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2099,6 +2099,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2115,7 +2116,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0

