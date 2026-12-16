Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454245;
	b=UfvxDP8uG2E819jfCKp1cIZwRqgnU6Kvzhnwb2OiAwi4xY0moYBwuhR0z5uzp/bWRH81
	 Ld6+EpPwFA7GH88Qxj+idSa6XAXNZynB6XO5fYlDGeYmNeTlZ7VPuhgjbH8nC0V012/6J
	 j1jUGuLVIv6/hNqm7tDgUgxwEAtQpbrTfd0lJpI6NeJ6cUj8C8RtN5xgnYq/hfWvwyKwA
	 QXOLsRdjjZ7EOTF6+ZK4lbo9rHLTR1M0I6IsmCSeJTpIEqg+yPd1Whdw3dtkBnvCmm2iv
	 5kZQ5qDtDGSw2wLwS98qyuqNxxsB6mR8PI1YHF6fkXlscmtJM3EVc+aF1xtiNH1k25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
	b=gCxelrmgIN14/Q5BessrY6futg/z8BJEF41vi9s67BLCCjPw2z7RdVDNG0BrGKlb1bH2
	 DzObb5GY9d1M607FVlX//SeWx8KBCS/cH/kDgA384dHajHNeAGqs034HfmnrqaDC2b72r
	 X30Vc4TkTMn/LQgLJYdM5WY7iYFeVNCnmcFA62UDMiIAO8Cs3tlU8nlde+GPnsePvIF48
	 UzsKbgtL5/o31AwXE4WMi4eKp+4XYMBMUxdoRjnf3vhIE8AHjYphjm7Ki/BJslQwIEZ6v
	 BxCJ1ObgXkBukeWnIYnybVGseOJ6gMsL5eYidwH7FAHNHo9qHkTleVKNBVYTryLdMsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37368606A33A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37368606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce3f051738eso18249a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454244; x=1798059044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=LhvNK8AR6cQOifk4k4pqimwfDz2PAmYcAzjcoyA2nF7adn5kcb/I+xFwsuB4Xd8yTj
         7bIeSOcLHxwzcaH8PyPxMBviZ+1s1ozui0/MDPoVYauiEb8Vcf9uWJ0dJ1JOfqnBdVvJ
         xY5hDZdmza1IWdhdKisxpU4G7vtiyCj1YgHYe3KlfskvOS5qkeQo3TqpVWrCP7Nn/pcR
         uMezZX/uh7QbdWD/PIOCKBvpaY3i57O81EsYUVlb+W4qvVcPOwdj1eA/0hAmMm5PiQkB
         4t9kzUqn6xs2kQ05/Ze2WjNQV8ASS/b4oZOaNoCC5UDvylUoTa9JWq9xZpD5vyPVpil3
         BTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454244; x=1798059044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=CRsx8hTx+wfgwAc60SIpkm+IW5vzOQNYbQRooBPCyuLR2THzyXSGKbA8XywKEf5KuB
         VEmnRGgSfG7PoaeTlVmQEBDTHcSkqlvsPwCGsjwqna2J9W6BBOfRpi19SxIY8Lsxr2CU
         VBZetSidaaxIRbB2GO2ttuw8M/UJb8ShMzjevrVnovS6wwRHKCEMWrbwF0aYDClMXAoo
         0vArwtryYgvO+N5NkYf2Ma6icjGoD+uuiROs+A1QVKRE3bRB9J8shuaUX0hDHrubFBFX
         LEaroAW+WX9AOmkyvHdoM1J9uZkgiHc+o0ifL4v50E1oVdGgK7qzAiBHyuM6cTuZDTUn
         0XCQ==
X-Forwarded-Encrypted: i=1; AL+hErE/4uF/beliY00BSpuAz73cT0RYGuhwmCT6Y7MswDdcrjYAoqH1QIVaiYvEgQUz6ZQ8tZiRBq0qOwZtEoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl4sVV4llWa4nHxkYEe+zd5MXIaqC4SaTMibR/Oizmsh7Dk0C4
	t8SXtj5lDL/m91PY8axFjEUw9ACFqjI9t2Vyu4xfXhMNrIbqcPhH95Y=
X-Gm-Gg: AZFdTZctRNcTjhDFlYeY3n5uw3/yQAWfa1P9xsxjpvMVkrI+FN50gO/ELR6Ethqkf9o
	mclkTikI91Nz4mPP+6OS6HsB2eUGvM6ltP+QtGRo9RFvCbFnL89als2EOzmfnKu58cYaHorkYEk
	R8jFZyIX9SxjIz1dBgvut9oV66RWaWsoG0yfPV6A79OimfBEsogEra57+dGe3OyiE7GAA1mI+zs
	Frox8/3yNJHkSHYXAvBDeY94kQPMNYWn4pW1rrHL0A3r3zJw3ahpRWyrmYZwEwS8wFbt59m2FS2
	3C9bLhj46zBPoVS6RxNGisNP1uImxhLMPNiR1EGyOhGUqz6jgIuOc4PwRGp8tq1HYKXM7EYmCDX
	+hroHwCHnRwezNana5zL4M7OJrBoLTFeQdLEKfQPZd5aZy9aHves+VmKFhZVWNn5mxzbis2Ko/D
	HqHm3/yzNmfVbECw4fZfLNmWcoUAZQEbadCDDDHJd0k86/zvNoyugoeZDIqFPd5+BQ/m4BJwBb8
	uFMoRjh60aauUgXCFCHmw3hbmgL0doRYaiY6nyRFbdTonIMFYRMzRXeIJQzZW1iqK6LlKH0pf9/
	hGmGkt4UGIGnPvkopt7g3DXr8olGDxNrfxNJyIdSXbPQ/jlnJffTQch2+pJ4ihCQv4ad6LWZV/P
	IKP4CsM6SO1jZTsxbSpWV744lgOzfBY+mTlFX
X-Received: by 2002:a05:6a20:a109:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-4285f899139mr3562121637.26.1797454244400;
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm4092001a12.4.2026.12.16.12.50.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sunrpc: Use rpc_release_client() in rpc_clnt sysfs show handlers
Date: Thu, 17 Dec 2026 04:50:37 +0800
Message-ID: <rc-900-20261210-vc-488-5dd97499df94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rpc_sysfs_clnt_version_show(), rpc_sysfs_clnt_program_show() and
rpc_sysfs_clnt_max_connect_show() take a client reference with
refcount_inc_not_zero() but drop it with a bare refcount_dec(). If the
owner drops what would be the last reference with rpc_release_client(),
e.g. from rpc_shutdown_client() on NFS unmount, while such a read holds
its reference, the owner's put leaves the count at 1 and the reader's
refcount_dec() takes it to 0, which only warns and saturates the
counter. rpc_free_client() then never runs, so the client stays on the
per-net client list and keeps its transport, parent client and sunrpc
module references. The files are world-readable, so any local user can
supply the racing read.

Drop the reference with rpc_release_client(), as the debugfs and
rpc_pipefs readers of cl_count do. Removal of the client's sysfs
directory is already deferred to rpc_free_client_work(), so a show
handler that drops the last reference does not wait for its own file
to be removed.

Fixes: 88efd79c3f1d ("sunrpc: Add a sysfs files for rpc_clnt information")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_SUNRPC=y, CONFIG_NFS_FS=y (object only, no new warnings).
Not runtime-tested.
Independent of "SUNRPC: set sysfs back-pointers before publishing the
kobjects" (https://lore.kernel.org/r/17858404-B0C8-4FF0-B3D0-9320DB4DB8E4@stu.pku.edu.cn),
which fixes the publish side of the same attributes; the two touch
different hunks and apply in either order.
Trigger: any local user reading /sys/kernel/sunrpc/rpc-clients/clnt-*/{rpc_version,program,max_connect} (0444) while the client's owner drops its last reference; the teardown itself comes from root (umount) or kernel-driven client shutdown, not from the reader.
Found by our LLM-integrated static analysis tool under development.

 net/sunrpc/sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..5d7dca043b77 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -108,7 +108,7 @@ static ssize_t rpc_sysfs_clnt_version_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u", clnt->cl_vers);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -123,7 +123,7 @@ static ssize_t rpc_sysfs_clnt_program_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%s", clnt->cl_program->name);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -138,7 +138,7 @@ static ssize_t rpc_sysfs_clnt_max_connect_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u\n", clnt->cl_max_connect);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
