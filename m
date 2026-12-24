Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078403;
	b=f2lwyBic/USpMOuzxTjpYZ0QFuGmqOj64Nup7onCYguDlm+KKWvUu1+7Vh/vdS+o8GYJ
	 +qyfzRU99ie74jQatrq4snyrq5u2J54yyK1gaOpVgaSn3/t22V3gf3iatBDCj6ORXrw2N
	 7NXIX2hX1pYyJFA5Y6jGalSdHv/jOQXDw3o28PSCxmo8sXi5DFc+VaOA3CWR+m3lvPzx5
	 lOgWLxDqytgdnlmBxU2YNZ/14CT+dpSRj92vxDhNy3kBjuHro1itulu7oZkI2EgsBl4gj
	 neyw8BWi6Lc5TEnWNTIAE0Qeu+nVPF7FhaKlzkn0Np913crbJ6z+Z8BTkXmR4vAeTAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
	b=Sv9lGlQ5uZPmj0jYSQpk4T020/cKEd31PgPNsuVB5O/7Ma78zCyxBQXWJiVmohpHEI0X
	 aGZXcNqEpeMtjTj5Wwt6a+bXmEM3GlDFJ1ML20PN3GP6hL3VTVwWMMzagy5CXeWpYT4iG
	 rxaWehQcJ+khtpazYDbM8+8kwrWleyJuvn5W/ercaVILyYxWto5laYL9RVr5h2VXaMwBe
	 ijwJtstylYTIEM/sMxAOh/cPxgq9rF0TCesfvzD9ln9enjS8zhnD0XyM0PjtlK7vkDppE
	 0n4ca8BPcE0sGuRu4EpBwKkMkfA5fyn5tmcdtp8H65+hvTj4spvrDnItx5hRCPN/L+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CCF7606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CCF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H4UclepS
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3411915c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078402; x=1798683202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=H4UclepSWt2B1FKnOMkFAvhrN6N5JHXa/VEqdjFfJ+YEuVu6fwuyr6PWmZEKe6k7Pw
         iAaol4msEUnelLAZ1w3XIe2n9riP22t1FPwBWSpWbXJW7YFua4Vx1fmPUIfWd0NWbl0m
         oLyIIOma42QDGV95xy/2D9P3dK6EGd/o2w9pmS+UTXVGx3u/g+jsjBtSAVuY2pXujRse
         As2vNbmt16uX5aQGwABzBg+fH6ubv1SVGigw/7LLnSB/w2S1O4fnEISA/Q/dE41Tlp8f
         esoqiNeBgRpf32J3U7/J5WhANb2Cu8lYns8T1prhWX+lZEUWV+XmSbQfjyBAj2UJjbLW
         qmtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078402; x=1798683202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nc54uHNGrmEF3OoAaYDIudwDD3IKXMdsxPn9aXa6zo=;
        b=plGwQD8Wu/apWaxmWtUwYZFUvnjmkOB3ZZObCzA7Wvq0EwNtxic5yU5qrbKfLk+U8v
         HOJSoTJHTe8wwdyHG1i8u3EIMEv/Dbwh74Bu6IjC8go2sE9+Dh3hFcufLrIp2l8wcBB6
         gC9GIaK2LW2gNkY+xUTcboNS3KsX5+Z8T2yPsskE884kBVEfvsrRnI+L4LsgSuRsE1Cb
         g82pmwp2QcigxPzDRFCdGlCPfUC27BO24t3eaz7kgfT70iW8EZ08wRmmieKrb5+pjyTI
         BVP14LJiNg9yUWCcQbcXQHRhsrRdqy0Ac0fqCM4OFklp458zfMMlT663+T7OalMpX1rc
         /QMg==
X-Forwarded-Encrypted: i=1; AL+hErFggxSbOkIdLnu4Tb/i1bK2tuL8cgfhIoR4H4G4MMq3QrEqZ3XL93HjiqS+Zx/Hn4kBHvbuXF6M0TjmAfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+j2wkz4vU3mInBp+/44rAtr+fWn4963cvup1C/S+54zD7j3Fd
	OepdIf2lFgRGKONY7DnmqaQhH5Z8Nyv67asNqwR0LolvY3LMOTPXZpPbjBACCh5a0h0mrOmj
X-Gm-Gg: AZFdTZfaNbbllYq2UGTD619HuOg5cotzIEdWx+gxnVhLxh0PyOiqvZTmNQ5B+LkWh7+
	ZA6Vlr+1I/DNnDzCLjJ50nY+Da1Ug/UbqcGqNpIG32kVpXJWugkrChRqGotKPYL9o22/hHp86t6
	0BrDe0j+NXF9gwYmkRVTzvqXixcZjwKznvqNuJWam8crv62jjIyiId3axyTp+KFe3L4H9qYYqGs
	wfwY6pETLV+SAOXUhEw+GVNT1OeMdGJ7XI2u3IU3+sF9z//VU2LmiILYSoqycPgxOsdskqZvXeL
	hcUI28RYJFssA26cZp+ZX1z2qG2KmlV6rZAaB5RKWplIGyzZAB1VA+m0KyMvtd5iptujYNAuR6t
	khWPxw7/sP0ZdvUO8ddmT65hIzBglieDoOFTPyp4KhevtPvHt4Hg9wpApvV79KfpS7Jc2m/Soqi
	Vyp9wQf0zjtPahdzwSugUaWk8HOKToNyLPdhZRsjOztnvMix6CLWLfyV0wQ11oVtripXMmQu/bF
	aGrhRjS+bwNzd72VBnvFaKmsr94so9CEn78mfJwxo7kx/gljWNPLdoAvqhIXAxpcNAt/Re9GI19
	WTmmcSC7QXAx/C3ieJqPkRefqAW5QOJV44ucVyPhIMF0Sqceq8itsYwEtNJCPQYshMDnUQjoPbm
	/i1PeF/4Z62XQgHM=
X-Received: by 2002:a05:7023:c9e2:20b0:1a7:7160:ffc8 with SMTP id a92af1059eb24-1c9b6883eedmr6581722c88.10.1798078402312;
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm48727719c88.10.2026.12.23.18.13.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:22 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 10:13:17 +0800
Message-ID: <20261224021317.57129-1-zhuruofan.zrf@alibaba-inc.com>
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  For a synchronous READ mid, complete it as malformed
and return an error to the waiter.  Apply the same check in the
decryption offload worker smb2_decrypt_offload(), which dequeues the mid
before calling handle_read_data().  Keep other commands such as echo
and write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..c5390d7 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,18 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		smb2_add_credits_from_hdr(dw->buf, dw->server);
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		wake_up_all(&dw->server->response_q);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5534,16 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		wake_up_all(&server->response_q);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

