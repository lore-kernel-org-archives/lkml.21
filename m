Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797384614;
	b=WCJyWal7QkcUjxIM7Eidd4Zct9es8lJVrNxoLpMDzX87W4BJWw0opoAZz9P1IWWMptCA
	 tG/Qe3dTG3apyJjOh2vn1i4+zpnJxQwdOKMF8MuyzDMAxV0of0R8QDM3xoTA2X+SRkdM+
	 /Bk8pW0wKx3BrmDEIyMWqamjWkz1ZDeeHdOW0kvQodR/2yIEC3KHk6oQ+pr1bzI/FlzaT
	 7K0EK4SJBEK97Qo/h5CYv33SXlnIXVzP9pzMRRbMfV8M4dgiThd7HD+/uvTlzrBgdWuma
	 kysjhPuObnWzXVnoiGETrAnYrUJzOcwauHdEcWFn37kXB9bbelrr0OMVvFDP4efbNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797384614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=h1+k6xmeVbof4J2g0toQR8jnrzOLACj5+3Oq0h6jQ4c=;
	b=2obgRVlMgqDPDREvRuWLVMZiqXt7k3uV5HkAB5kSwn6dxFDbLh3ju5ZsVhQO/qtn00il
	 CALmDXAfChve11Jf1TG7ktCc1YoCUPfCZcVmJ38QJouB72ELFGdmQjd86YKGV26uLBq3g
	 kohOJwM8z/alewLu7B5II6SsC1EsyWD5zvrrqZsD0HXT2KjMT+2A41APJXN6LJpI+OSj4
	 gYK3EINupbeGV6EJ9+TnCHHM9h9m+qJQ9lKjN8eKdXicTRYKzyz5w1eWbLEENAxpU4KKg
	 3iYaiRm/sxdpg6wjxo4d0d5eYzELYIdeSlX8O4MKNAq5R/XVgQSQMbpEnawhfHf+zFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSW6+kbH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF706606A32E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dSW6+kbH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A821F01568;
	Wed, 16 Dec 2026 01:30:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797384614;
	bh=h1+k6xmeVbof4J2g0toQR8jnrzOLACj5+3Oq0h6jQ4c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dSW6+kbHeYW6HEWqK/NBb61OXKyAfCIq1HKdt/z4d7Xg0tQ6ZUB7Xm3TvGgykE4K/
	 l924TI/kvHUYzECZ+JdARNYNdPJWozAtcduiRTbyBZTGkqHFyNln4LIiL5REvtnwuk
	 x4E1NC6+azgsSO9nTJXs87zRT3ASxrmYEpte9JGItr8LeChhqLMoJIVgm2ft9GmZkf
	 3MSkw2OArxSsPpr4lxLsvpGa3grwh2dB9yig4yZLd2nib2QwbXzNo8nJB8GZFSyMfn
	 ixp9m/0BCOlmu09G9U8EHZjZHyeeiF/zjy2uvDFFYeI5//WIAV56vyqJDLGbuUNxql
	 OW7KtmOzMP/Iw==
From: Danilo Krummrich <dakr@kernel.org>
To: arnd@arndb.de,
	gregkh@linuxfoundation.org,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	graf@amazon.com,
	aliceryhl@google.com
Cc: linux-kernel@vger.kernel.org,
	linux-um@lists.infradead.org,
	aws-nitro-enclaves-devel@amazon.com,
	Danilo Krummrich <dakr@kernel.org>
Subject: [PATCH 4/8] um: harddog: preserve errors from run_helper()
Date: Wed, 16 Dec 2026 02:29:45 +0100
Message-ID: <20261216012953.2904373-5-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216012953.2904373-1-dakr@kernel.org>
References: <20261216012953.2904373-1-dakr@kernel.org>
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

run_helper() already returns a negative errno on failure. Negating it
makes harddog_open() return a positive value, which triggers a warning
in do_dentry_open() and turns the original error into -EINVAL.

Pass the error through unchanged. This also fixes the sign of the errno
printed in the error message.

Returning positive error numbers would also interfere with the retry
logic introduced in misc_open() subsequently.

Signed-off-by: Danilo Krummrich <dakr@kernel.org>
---
 arch/um/drivers/harddog_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/um/drivers/harddog_user.c b/arch/um/drivers/harddog_user.c
index 9ed89304975e..67359e256c0d 100644
--- a/arch/um/drivers/harddog_user.c
+++ b/arch/um/drivers/harddog_user.c
@@ -71,7 +71,7 @@ int start_watchdog(int *in_fd_ret, int *out_fd_ret, char *sock)
 	close(in_fds[1]);
 
 	if (pid < 0) {
-		err = -pid;
+		err = pid;
 		printk("harddog_open - run_helper failed, errno = %d\n", -err);
 		goto out_close_out;
 	}
-- 
2.56.1

